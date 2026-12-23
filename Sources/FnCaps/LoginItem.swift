import FnCapsCore
import Foundation
import ServiceManagement

/// SMAppService.mainApp 래퍼. .notFound/.notRegistered 상태라는 이유로 등록을 막지 않는다(Pitfall 4).
final class LoginItem {
    private(set) var lastRegisterFailed = false
    /// 마지막으로 읽은 상태. `SMAppService.status`는 동기 XPC 왕복이라 틱마다 읽지 않는다(PERF-02).
    /// 다시 읽는 곳은 시작, 설정창을 열 때, 앱이 다시 활성화될 때, 등록·해제를 시도한 뒤다.
    private var cachedRaw: Int?

    /// 상태를 한 번 읽어 캐시를 새로 채운다. 메인 스레드에서만 부른다.
    func refresh() {
        cachedRaw = SMAppService.mainApp.status.rawValue
    }

    var rawStatus: Int {
        if cachedRaw == nil { refresh() }
        return cachedRaw ?? SMAppService.mainApp.status.rawValue
    }

    var presentation: LoginItemPresentation {
        .from(rawStatus: rawStatus, registerFailed: lastRegisterFailed)
    }

    @discardableResult
    func setEnabled(_ on: Bool) -> Bool {
        // 등록·해제를 시도하면 상태가 바뀔 수 있다(승인 대기 포함). 성공·실패 모두 다시 읽는다(PERF-02).
        defer { refresh() }
        do {
            if on {
                try SMAppService.mainApp.register()
            } else {
                try SMAppService.mainApp.unregister()
            }
            lastRegisterFailed = false
            return true
        } catch {
            let e = error as NSError
            AppLog.info("login register failed domain=\(e.domain) code=\(e.code)")
            if on { lastRegisterFailed = true }
            return false
        }
    }

    /// 첫 실행에서만 한 번 등록을 시도한다. 이후 사용자 선택은 덮어쓰지 않는다(D-11).
    func registerOnFirstLaunch(_ defaults: UserDefaults) {
        let done = defaults.object(forKey: "loginItemInitialized") as? Bool ?? false
        guard !done else { return }
        setEnabled(true)
        defaults.set(true, forKey: "loginItemInitialized")
    }

    func openSystemSettings() {
        SMAppService.openSystemSettingsLoginItems()
    }
}
