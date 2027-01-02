import Foundation

/// Pure state machine that decides what the event tap does with fn (Globe) events.
///
/// Only the keycode 63 flagsChanged transition is used to detect fn press/release (the tap
/// interprets it and feeds `.fnFlags`). Keycode 179 is always consumed while the tap is
/// installed (Phase 1 E2d). Time is injected (callback passes `ProcessInfo.processInfo.systemUptime`);
/// only `downAt` and `used` are stored, no key history.
public struct FnGesture: Equatable {
    public enum Input: Equatable {
        case fnFlags(down: Bool, now: TimeInterval)
        case otherKeyDown(keyCode: UInt16)
        case otherKeyUp
        case otherFlagsChanged
        case systemDefined
        case mouseDown
        case globeKey179
        case reset
    }

    public enum Output: Equatable, Sendable {
        case pass
        case consume
        case consumeAndSwitch
    }

    /// When true, a press held for `longPressThreshold` or longer is cancelled (consumed, no switch).
    /// 엔진 초깃값은 꺼짐이고, 앱 기본값은 `cancelOnLongPressDefault`로 `start()`가 넣는다.
    public var cancelOnLongPress = false
    public static let longPressThreshold: TimeInterval = 0.5

    /// 앱 설정 「fn을 오래 누르면 바꾸지 않기」의 기본값.
    /// 앱 설정 기본값은 켜짐(사용자 결정 2026-12-20, 09-UAT S1, quick 261220-vg8).
    /// 옛 02 D-13의 기본 꺼짐을 대체한다. 저장값이 있으면 그 값을 쓴다.
    public static let cancelOnLongPressDefault = true

    /// defaults에 저장된 값에서 「fn을 오래 누르면 바꾸지 않기」를 해석한다.
    /// 저장값이 있으면 그 값을 쓰고, 없거나 Bool이 아니면 `cancelOnLongPressDefault`를 쓴다.
    /// 저장소에 쓰지 않는 순수 함수다(T-261220-vg8-01).
    public static func resolvedCancelOnLongPress(stored: Any?) -> Bool {
        stored as? Bool ?? cancelOnLongPressDefault
    }

    /// 0.9.5 한 번 켜기를 마쳤다는 표시 키.
    public static let cancelOnLongPressTurnOnKey = "cancelOnLongPressTurnedOn.v095"

    /// 0.9.5로 올린 뒤 처음 켤 때 한 번만, 꺼짐으로 저장된 설정을 켠다(사용자 결정 2026-12-23).
    /// 표시를 먼저 남기고 메모리에서 읽히는지 확인한 뒤 바꾼다(디스크 플러시 보장이 아니라 저장소 쓰기 거부
    /// 테스트·방어용 가드, 09-REVIEW IN-05). 그래야 뒤에 사용자가 끈 값을 다시 켜지 않는다.
    /// 값을 바꿨으면 true를 돌려준다.
    @discardableResult
    public static func turnOnCancelOnLongPressOnce(defaults: UserDefaults, key: String) -> Bool {
        guard defaults.object(forKey: cancelOnLongPressTurnOnKey) as? Bool != true else { return false }
        defaults.set(true, forKey: cancelOnLongPressTurnOnKey)
        guard defaults.object(forKey: cancelOnLongPressTurnOnKey) as? Bool == true else { return false }
        guard defaults.object(forKey: key) as? Bool == false else { return false }
        defaults.set(true, forKey: key)
        return true
    }

    public var isFnDown: Bool { downAt != nil }
    private var downAt: TimeInterval?
    private var used = false

    public init() {}

    public mutating func handle(_ input: Input) -> Output {
        switch input {
        case .fnFlags(let down, let now):
            if down {
                if downAt == nil {
                    downAt = now
                    used = false
                }
                return .pass
            }
            guard let start = downAt else { return .pass }
            let duration = now - start
            downAt = nil
            if used { return .pass }
            if cancelOnLongPress && duration >= Self.longPressThreshold { return .consume }
            return .consumeAndSwitch
        case .otherKeyDown, .otherFlagsChanged, .systemDefined, .mouseDown:
            if downAt != nil { used = true }
            return .pass
        case .otherKeyUp:
            return .pass
        case .globeKey179:
            return .consume
        case .reset:
            downAt = nil
            used = false
            return .pass
        }
    }
}
