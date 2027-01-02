import Testing
@testable import FnCapsCore

private let ctrl: UInt64 = 0x40000
private let opt: UInt64 = 0x80000
private let shift: UInt64 = 0x20000
private let cmd: UInt64 = 0x100000

/// D-46 「지정 단축키」의 순수 규칙: 조합 판정(빼앗기), 끄기 판정, 시스템 조합 집합,
/// 탭 맞춤 상태 기계, 표시 글자.
@Suite struct AssignedShortcutChordTests {
    // MARK: ChordValidation

    @Test func singleModifierChordsAccepted() {
        // D-46: 수정 키 하나만 있어도 받는다(연구 §3-3의 「둘 이상」 권고는 채택하지 않음).
        for flags in [ctrl, opt, cmd, shift, ctrl | opt] {
            let result = ChordValidation.validate(
                keyCode: 38, flags: flags, for: "R", existing: [:], reservedKeyCode: 79)
            #expect(result == .accepted(KeyChord(keyCode: 38, modifiers: flags), takenFrom: nil))
        }
    }

    @Test func noModifierRefused() {
        let none = ChordValidation.validate(keyCode: 38, flags: 0, for: "R", existing: [:], reservedKeyCode: nil)
        #expect(none == .refused(.noModifier))
        // ⇪(0x10000)와 fn(0x800000)은 수정 키 비트가 아니다.
        let caps = ChordValidation.validate(keyCode: 38, flags: 0x10000, for: "R", existing: [:], reservedKeyCode: nil)
        #expect(caps == .refused(.noModifier))
        let fn = ChordValidation.validate(keyCode: 38, flags: 0x800000, for: "R", existing: [:], reservedKeyCode: nil)
        #expect(fn == .refused(.noModifier))
    }

    @Test func modifierKeyCodesAndGlobeRefused() {
        // ⌘ 54/55, ⇧ 56/60, ⇪ 57, ⌥ 58/61, ⌃ 59/62, fn 63, 🌐 179.
        for keyCode in [54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 179] as [UInt16] {
            let result = ChordValidation.validate(
                keyCode: keyCode, flags: ctrl, for: "R", existing: [:], reservedKeyCode: nil)
            #expect(result == .refused(.notAKey), "keyCode \(keyCode)")
        }
    }

    @Test func reservedCapsFKeyRefused() {
        // Caps용으로 쓰는 F 키(보통 F18 79)는 단축키로 받지 않는다.
        let result = ChordValidation.validate(keyCode: 79, flags: ctrl, for: "R", existing: [:], reservedKeyCode: 79)
        #expect(result == .refused(.notAKey))
    }

    @Test func allCapsCandidateFKeysRefused() {
        // IN-03: Caps 키는 나중에 다른 후보로 바뀔 수 있으므로 후보 전부를 거절한다.
        for keyCode in CapsKey.candidates.map({ UInt16($0.keyCode) }) {
            let result = ChordValidation.validate(
                keyCode: keyCode, flags: ctrl, for: "R", existing: [:], reservedKeyCode: nil)
            #expect(result == .refused(.notAKey), "keyCode \(keyCode)")
        }
        let plain = ChordValidation.validate(keyCode: 0x00, flags: ctrl, for: "R", existing: [:], reservedKeyCode: nil)
        #expect(plain == .accepted(KeyChord(keyCode: 0x00, modifiers: ctrl), takenFrom: nil))
    }

    @Test func validateReportsTakenFromOtherSource() {
        // W4 「겹침은 막지 않는다」: 거절하지 않고 가져올 소스를 알린다.
        let chord = KeyChord(keyCode: 38, modifiers: ctrl | opt)
        let result = ChordValidation.validate(
            keyCode: 38, flags: ctrl | opt, for: "R", existing: ["V": chord], reservedKeyCode: nil)
        #expect(result == .accepted(chord, takenFrom: "V"))
    }

    @Test func sameSourceChordIsNotTakenFromItself() {
        let chord = KeyChord(keyCode: 38, modifiers: ctrl)
        let result = ChordValidation.validate(
            keyCode: 38, flags: ctrl, for: "R", existing: ["R": chord], reservedKeyCode: nil)
        #expect(result == .accepted(chord, takenFrom: nil))
    }

    @Test func usableShortcutNeedsModifierAndOrdinaryKey() {
        // A1-11: 녹화를 거치지 않고 저장소에서 온 조합도 같은 기준으로 거른다.
        for flags in [ctrl, opt, shift, cmd, ctrl | opt] {
            #expect(ChordValidation.isUsableShortcut(KeyChord(keyCode: 0, modifiers: flags)))
        }
        #expect(ChordValidation.isUsableShortcut(KeyChord(keyCode: 122, modifiers: ctrl)))  // F1
        #expect(!ChordValidation.isUsableShortcut(KeyChord(keyCode: 0, modifiers: 0)))
        // ⇪·fn 비트는 KeyChord가 버리므로 수정 키 없음과 같다.
        #expect(!ChordValidation.isUsableShortcut(KeyChord(keyCode: 0, modifiers: 0x10000 | 0x800000)))
        for keyCode in ChordValidation.modifierKeyCodes {
            #expect(!ChordValidation.isUsableShortcut(KeyChord(keyCode: keyCode, modifiers: ctrl)), "keyCode \(keyCode)")
        }
        for keyCode in CapsKey.candidates.map({ UInt16($0.keyCode) }) {
            #expect(!ChordValidation.isUsableShortcut(KeyChord(keyCode: keyCode, modifiers: ctrl)), "keyCode \(keyCode)")
        }
    }

    @Test func blocksTypingForShiftAndOptionAlone() {
        #expect(ChordValidation.blocksTyping(KeyChord(keyCode: 38, modifiers: shift)))
        // IN-04: ⌥ 하나뿐인 조합도 ⌥로 치는 특수 문자·죽은 키를 가로챈다.
        #expect(ChordValidation.blocksTyping(KeyChord(keyCode: 38, modifiers: opt)))
        #expect(ChordValidation.blocksTyping(KeyChord(keyCode: 38, modifiers: opt | shift)))
    }

    @Test func blocksTypingFalseForOtherCombos() {
        #expect(!ChordValidation.blocksTyping(KeyChord(keyCode: 38, modifiers: 0)))
        #expect(!ChordValidation.blocksTyping(KeyChord(keyCode: 38, modifiers: ctrl)))
        #expect(!ChordValidation.blocksTyping(KeyChord(keyCode: 38, modifiers: cmd)))
        #expect(!ChordValidation.blocksTyping(KeyChord(keyCode: 38, modifiers: ctrl | shift)))
        #expect(!ChordValidation.blocksTyping(KeyChord(keyCode: 38, modifiers: opt | cmd)))
    }

    @Test func blocksTypingFalseForKeysThatTypeNothing() {
        // IN-05: ⌥·⇧ + 방향키·기능 키·Return 등은 글자를 내지 않으므로 알리지 않는다.
        for keyCode: UInt16 in [123, 124, 125, 126, 122, 96, 36, 48, 51, 53, 115, 121] {
            #expect(!ChordValidation.blocksTyping(KeyChord(keyCode: keyCode, modifiers: opt)))
            #expect(!ChordValidation.blocksTyping(KeyChord(keyCode: keyCode, modifiers: shift)))
            #expect(!ChordValidation.blocksTyping(KeyChord(keyCode: keyCode, modifiers: opt | shift)))
        }
        // Space는 ⌥로 줄 바꿈 없는 공백을 내므로 알린다.
        #expect(ChordValidation.blocksTyping(KeyChord(keyCode: 49, modifiers: opt)))
    }

    // MARK: TypingImpact

    @Test func typingImpactShiftedForShiftAlone() {
        #expect(ChordValidation.typingImpact(KeyChord(keyCode: 38, modifiers: shift)) == .shifted)
        // ⇧1처럼 숫자 키도 기호(「!」)를 내므로 같은 경고다.
        #expect(ChordValidation.typingImpact(KeyChord(keyCode: 18, modifiers: shift)) == .shifted)
    }

    @Test func typingImpactSpecialCharacterForOption() {
        #expect(ChordValidation.typingImpact(KeyChord(keyCode: 38, modifiers: opt)) == .specialCharacter)
        #expect(ChordValidation.typingImpact(KeyChord(keyCode: 38, modifiers: opt | shift)) == .specialCharacter)
        #expect(ChordValidation.typingImpact(KeyChord(keyCode: 49, modifiers: opt)) == .specialCharacter)
    }

    @Test func typingImpactNilForKeysThatTypeNothing() {
        for keyCode in ChordValidation.nonCharacterKeyCodes {
            for flags in [shift, opt, opt | shift] {
                #expect(ChordValidation.typingImpact(KeyChord(keyCode: keyCode, modifiers: flags)) == nil,
                        "keyCode \(keyCode)")
            }
        }
    }

    @Test func typingImpactNilForOtherModifiers() {
        for flags in [0, ctrl, cmd, ctrl | shift, ctrl | opt, opt | cmd, shift | cmd, ctrl | opt | shift] {
            #expect(ChordValidation.typingImpact(KeyChord(keyCode: 38, modifiers: flags)) == nil, "flags \(flags)")
        }
    }

    // MARK: AssignedShortcutPolicy

    @Test func isActiveTrueWhenEnabledAndAppOn() {
        #expect(AssignedShortcutPolicy.isActive(enabled: true, appOff: false))
    }

    @Test func isActiveFalseWhenAppOff() {
        #expect(!AssignedShortcutPolicy.isActive(enabled: true, appOff: true))
    }

    @Test func isActiveFalseWhenDisabled() {
        #expect(!AssignedShortcutPolicy.isActive(enabled: false, appOff: false))
        #expect(!AssignedShortcutPolicy.isActive(enabled: false, appOff: true))
    }

    // MARK: SystemChordSet

    @Test func systemChordSetMapsCarbonModifiers() {
        // Carbon ⌘ 0x100, ⇧ 0x200, ⌥ 0x800, ⌃ 0x1000만 CGEventFlags 비트로 바꾼다.
        let set = SystemChordSet(carbonEntries: [
            (49, 0x100, true), (50, 0x200, true), (51, 0x800, true), (52, 0x1000, true),
        ])
        #expect(set.contains(KeyChord(keyCode: 49, modifiers: cmd)))
        #expect(set.contains(KeyChord(keyCode: 50, modifiers: shift)))
        #expect(set.contains(KeyChord(keyCode: 51, modifiers: opt)))
        #expect(set.contains(KeyChord(keyCode: 52, modifiers: ctrl)))
        #expect(!set.contains(KeyChord(keyCode: 49, modifiers: 0)))
    }

    @Test func systemChordSetSkipsDisabledAndDropsFnBit() {
        // 꺼진 항목은 넣지 않는다. F 키·화살표의 fn 표시 비트(0x20000)는 남기지 않는다.
        let set = SystemChordSet(carbonEntries: [
            (49, 0x100, false), (79, 0x20000, true),
        ])
        #expect(!set.contains(KeyChord(keyCode: 49, modifiers: cmd)))
        #expect(set.contains(KeyChord(keyCode: 79, modifiers: 0)))
        #expect(!set.contains(KeyChord(keyCode: 79, modifiers: 0x20000)))
    }

    @Test func systemChordSetIncludesExtraChords() {
        // #60을 바꾼 동안 시스템 목록에 없는 입력 소스 조합(원래 #60, ⌃⌥Space)을 넣는 자리.
        let set = SystemChordSet(
            carbonEntries: [(49, 0x100, true)],
            extraChords: [KeyChord(keyCode: 49, modifiers: ctrl), KeyChord(keyCode: 49, modifiers: ctrl | opt)])
        #expect(set.contains(KeyChord(keyCode: 49, modifiers: ctrl)))
        #expect(set.contains(KeyChord(keyCode: 49, modifiers: ctrl | opt)))
        #expect(set.contains(KeyChord(keyCode: 49, modifiers: cmd)))
    }

    // MARK: #60·#61 추가 조합

    private let ctrlSpace = KeyChord(keyCode: 49, modifiers: ctrl)
    private let ctrlOptSpace = KeyChord(keyCode: 49, modifiers: ctrl | opt)

    /// `AppleSymbolicHotKeys` 항목 하나. 숫자는 시스템이 주는 것처럼 NSNumber로 들어간다.
    private func entry(enabled: Any, _ parameters: [Any]? = nil) -> [String: Any] {
        var out: [String: Any] = ["enabled": enabled]
        if let parameters { out["value"] = ["type": "standard", "parameters": parameters] as [String: Any] }
        return out
    }

    @Test func inputSourceDefaultsMatchMacOS() {
        #expect(SystemChordSet.defaultPreviousInputSource == ctrlSpace)
        #expect(SystemChordSet.defaultNextInputSource == ctrlOptSpace)
    }

    @Test func resolveMissingEntryUsesDefault() {
        #expect(SystemChordSet.resolveSymbolicEntry(nil, defaultChord: ctrlSpace) == ctrlSpace)
    }

    @Test func resolveDisabledEntryIsNil() {
        // macOS는 기본 조합을 끌 때 value 없이 enabled만 저장한다.
        #expect(SystemChordSet.resolveSymbolicEntry(entry(enabled: false), defaultChord: ctrlSpace) == nil)
        #expect(SystemChordSet.resolveSymbolicEntry(
            entry(enabled: false, [32, 49, 262144]), defaultChord: ctrlSpace) == nil)
    }

    @Test func resolveEnabledEntryUsesItsChord() {
        #expect(SystemChordSet.resolveSymbolicEntry(
            entry(enabled: true, [65535, 38, 0x140000]), defaultChord: ctrlSpace)
            == KeyChord(keyCode: 38, modifiers: ctrl | cmd))
        // 경계값 0과 127은 받는다.
        #expect(SystemChordSet.resolveSymbolicEntry(
            entry(enabled: true, [97, 0, 0x40000]), defaultChord: ctrlSpace) == KeyChord(keyCode: 0, modifiers: ctrl))
        #expect(SystemChordSet.resolveSymbolicEntry(
            entry(enabled: true, [65535, 127, 0x40000]), defaultChord: ctrlSpace)
            == KeyChord(keyCode: 127, modifiers: ctrl))
    }

    /// macOS가 기본 조합을 켜기만 해 `value` 없이 저장한 모양은 기본값이 살아 있는 것이다.
    @Test func resolveEnabledWithoutValueUsesDefault() {
        #expect(SystemChordSet.resolveSymbolicEntry(["enabled": true], defaultChord: ctrlSpace) == ctrlSpace)
        #expect(SystemChordSet.resolveSymbolicEntry(["enabled": false], defaultChord: ctrlSpace) == nil)
    }

    @Test func resolveUnassignedOrBrokenEntryIsNil() {
        // T-04-76: 미지정(65535)·범위 밖·손상 값은 겹침으로 세지 않는다.
        let broken: [[String: Any]] = [
            entry(enabled: true, [65535, 65535, 0]),
            entry(enabled: true, [65535, 128, 0x40000]),
            entry(enabled: true, [65535, -1, 0x40000]),
            entry(enabled: true, [32, 49]),
            entry(enabled: true, [32, "49", 262144]),
            entry(enabled: true, [32, 49, "x"]),
            entry(enabled: "yes", [32, 49, 262144]),
            ["value": ["parameters": [32, 49, 262144]] as [String: Any]],
            ["enabled": true, "value": "x"],
            [:],
        ]
        for (i, e) in broken.enumerated() {
            #expect(SystemChordSet.resolveSymbolicEntry(e, defaultChord: ctrlSpace) == nil, "case \(i)")
        }
    }

    @Test func extraChordsFollowBackupFor60() {
        let custom = KeyChord(keyCode: 38, modifiers: ctrl | cmd)
        let off = entry(enabled: false)
        // 백업이 있으면 실제 #60(FnCaps가 바꿔 둔 F18)은 보지 않는다.
        let live = entry(enabled: true, [65535, 79, 0])
        func chords(_ backup: ShortcutManager.OriginalBackup) -> [KeyChord] {
            SystemChordSet.inputSourceExtraChords(backup60: backup, live60: live, live61: off)
        }
        #expect(chords(.enabled(custom)) == [custom])
        #expect(chords(.absent) == [ctrlSpace])
        #expect(chords(.disabled) == [])
        #expect(chords(.malformed) == [])
    }

    @Test func extraChordsReadLive60WithoutBackup() {
        let off = entry(enabled: false)
        func chords(_ live60: [String: Any]?) -> [KeyChord] {
            SystemChordSet.inputSourceExtraChords(backup60: .notBackedUp, live60: live60, live61: off)
        }
        #expect(chords(nil) == [ctrlSpace])
        #expect(chords(off) == [])
        #expect(chords(entry(enabled: true, [65535, 38, 0x40000])) == [KeyChord(keyCode: 38, modifiers: ctrl)])
    }

    @Test func extraChordsReadLive61() {
        func chords(_ live61: [String: Any]?) -> [KeyChord] {
            SystemChordSet.inputSourceExtraChords(backup60: .disabled, live60: nil, live61: live61)
        }
        #expect(chords(nil) == [ctrlOptSpace])
        #expect(chords(entry(enabled: false)) == [])
        #expect(chords(entry(enabled: false, [32, 49, 786432])) == [])
        #expect(chords(entry(enabled: true, [32, 49, 786432])) == [ctrlOptSpace])
        #expect(chords(entry(enabled: true, [65535, 38, 0x40000])) == [KeyChord(keyCode: 38, modifiers: ctrl)])
        // 둘 다 없으면 macOS 기본값 두 개다.
        #expect(SystemChordSet.inputSourceExtraChords(backup60: .notBackedUp, live60: nil, live61: nil)
            == [ctrlSpace, ctrlOptSpace])
    }

    // MARK: ShortcutMatcher

    private let jChord = KeyChord(keyCode: 38, modifiers: ctrl | opt)

    @Test func matcherSwitchesAndSwallowsPairKeyUp() {
        var m = ShortcutMatcher(table: [jChord: "R"])
        #expect(m.handle(isDown: true, keyCode: 38, flags: ctrl | opt, autorepeat: false) == .switchTo("R"))
        #expect(m.handle(isDown: false, keyCode: 38, flags: ctrl | opt, autorepeat: false) == .swallow)
        // 짝 keyUp은 한 번만 삼킨다.
        #expect(m.handle(isDown: false, keyCode: 38, flags: 0, autorepeat: false) == .pass)
    }

    @Test func matcherRequiresExactModifierMatch() {
        var m = ShortcutMatcher(table: [jChord: "R"])
        #expect(m.handle(isDown: true, keyCode: 38, flags: ctrl | opt | shift, autorepeat: false) == .pass)
        #expect(m.handle(isDown: true, keyCode: 39, flags: ctrl | opt, autorepeat: false) == .pass)
    }

    @Test func matcherIgnoresCapsLockBit() {
        var m = ShortcutMatcher(table: [jChord: "R"])
        #expect(m.handle(isDown: true, keyCode: 38, flags: ctrl | opt | 0x10000, autorepeat: false) == .switchTo("R"))
    }

    @Test func matcherPausedPassesButStillSwallowsPendingKeyUp() {
        var m = ShortcutMatcher(table: [jChord: "R"])
        _ = m.handle(isDown: true, keyCode: 38, flags: ctrl | opt, autorepeat: false)
        m.paused = true
        #expect(m.handle(isDown: false, keyCode: 38, flags: 0, autorepeat: false) == .swallow)
        #expect(m.handle(isDown: true, keyCode: 38, flags: ctrl | opt, autorepeat: false) == .pass)
    }

    @Test func matcherAutorepeatSwallowsWithoutSecondSwitch() {
        var m = ShortcutMatcher(table: [jChord: "R"])
        _ = m.handle(isDown: true, keyCode: 38, flags: ctrl | opt, autorepeat: false)
        #expect(m.handle(isDown: true, keyCode: 38, flags: ctrl | opt, autorepeat: true) == .swallow)
    }

    @Test func matcherNeverSwallowsKeyWithoutModifier() {
        // A1-11: 수정 키 없는 조합이 표에 직접 들어와도 일반 글쇠를 삼키지 않는다.
        var m = ShortcutMatcher(table: [KeyChord(keyCode: 0, modifiers: 0): "K"])
        #expect(m.handle(isDown: true, keyCode: 0, flags: 0, autorepeat: false) == .pass)
        #expect(m.handle(isDown: true, keyCode: 0, flags: 0, autorepeat: true) == .pass)
        #expect(m.handle(isDown: false, keyCode: 0, flags: 0, autorepeat: false) == .pass)
        #expect(m.handle(isDown: true, keyCode: 0, flags: 0x10000, autorepeat: false) == .pass)
    }

    @Test func matcherResetForgetsSwallowedKey() {
        var m = ShortcutMatcher(table: [jChord: "R"])
        _ = m.handle(isDown: true, keyCode: 38, flags: ctrl | opt, autorepeat: false)
        m.reset()
        #expect(m.handle(isDown: false, keyCode: 38, flags: ctrl | opt, autorepeat: false) == .pass)
    }

    /// 겹친 단축키 시험용 표와 두 키를 누른 상태(⌃A → ko, ⌃S → ja). 수정 키 ⌃는 먼저 뗀 것으로 본다(A3-02).
    private func overlappedMatcher() -> ShortcutMatcher {
        var m = ShortcutMatcher(table: [
            KeyChord(keyCode: 0, modifiers: ctrl): "ko",
            KeyChord(keyCode: 1, modifiers: ctrl): "ja",
        ])
        #expect(m.handle(isDown: true, keyCode: 0, flags: ctrl, autorepeat: false) == .switchTo("ko"))
        #expect(m.handle(isDown: true, keyCode: 1, flags: ctrl, autorepeat: false) == .switchTo("ja"))
        return m
    }

    @Test func matcherSwallowsOverlappedKeysInAnyReleaseOrder() {
        // A3-02: 떼는 순서와 상관없이 두 키의 자동 반복과 뗌을 모두 삼킨다.
        for order: [UInt16] in [[0, 1], [1, 0]] {
            var m = overlappedMatcher()
            for key in order {
                #expect(m.handle(isDown: true, keyCode: key, flags: 0, autorepeat: true) == .swallow)
                #expect(m.handle(isDown: false, keyCode: key, flags: 0, autorepeat: false) == .swallow)
            }
            for key in order {
                #expect(m.handle(isDown: true, keyCode: key, flags: 0, autorepeat: false) == .pass)
                #expect(m.handle(isDown: false, keyCode: key, flags: 0, autorepeat: false) == .pass)
            }
        }
    }

    @Test func matcherPausedStillSwallowsOverlappedKeyUps() {
        var m = overlappedMatcher()
        m.paused = true
        #expect(m.handle(isDown: false, keyCode: 0, flags: 0, autorepeat: false) == .swallow)
        #expect(m.handle(isDown: false, keyCode: 1, flags: 0, autorepeat: false) == .swallow)
        #expect(m.handle(isDown: true, keyCode: 0, flags: ctrl, autorepeat: false) == .pass)
        #expect(m.handle(isDown: true, keyCode: 1, flags: ctrl, autorepeat: false) == .pass)
    }

    @Test func matcherResetForgetsOverlappedKeys() {
        var m = overlappedMatcher()
        m.reset()
        #expect(m.handle(isDown: false, keyCode: 0, flags: 0, autorepeat: false) == .pass)
        #expect(m.handle(isDown: false, keyCode: 1, flags: 0, autorepeat: false) == .pass)
    }

    @Test func matcherRecoversFromMissedKeyUp() {
        // A3-02: 짝 keyUp을 놓쳐도 같은 키의 새 누름은 새로 판정한다.
        var m = ShortcutMatcher(table: [KeyChord(keyCode: 0, modifiers: ctrl): "ko"])
        #expect(m.handle(isDown: true, keyCode: 0, flags: ctrl, autorepeat: false) == .switchTo("ko"))
        #expect(m.handle(isDown: true, keyCode: 0, flags: 0, autorepeat: false) == .pass)
        #expect(m.handle(isDown: false, keyCode: 0, flags: 0, autorepeat: false) == .pass)
        #expect(m.handle(isDown: true, keyCode: 0, flags: ctrl, autorepeat: false) == .switchTo("ko"))
        // 이번에도 뗌을 놓친 채 같은 단축키를 다시 누르면 다시 전환한다.
        #expect(m.handle(isDown: true, keyCode: 0, flags: ctrl, autorepeat: false) == .switchTo("ko"))
        #expect(m.handle(isDown: false, keyCode: 0, flags: 0, autorepeat: false) == .swallow)
    }

    // MARK: ChordFormatter

    private func name(_ s: String?) -> (UInt16) -> String? { { _ in s } }

    @Test func formatterModifierOrderAndUppercase() {
        let chord = KeyChord(keyCode: 38, modifiers: ctrl | opt | shift | cmd)
        #expect(ChordFormatter.text(chord, keyName: name("j")) == "⌃⌥⇧⌘J")
        #expect(ChordFormatter.text(KeyChord(keyCode: 38, modifiers: opt), keyName: name("j")) == "⌥J")
        #expect(ChordFormatter.modifierText(shift | cmd) == "⇧⌘")
    }

    @Test func formatterSpecialKeys() {
        #expect(ChordFormatter.text(KeyChord(keyCode: 49, modifiers: cmd), keyName: name(" ")) == "⌘␣")
        #expect(ChordFormatter.text(KeyChord(keyCode: 36, modifiers: shift), keyName: name("x")) == "⇧↩")
        #expect(ChordFormatter.text(KeyChord(keyCode: 48, modifiers: ctrl), keyName: name("x")) == "⌃⇥")
        #expect(ChordFormatter.text(KeyChord(keyCode: 51, modifiers: cmd), keyName: name("x")) == "⌘⌫")
        #expect(ChordFormatter.text(KeyChord(keyCode: 53, modifiers: opt), keyName: name("x")) == "⌥⎋")
        #expect(ChordFormatter.text(KeyChord(keyCode: 123, modifiers: ctrl), keyName: name("x")) == "⌃←")
        #expect(ChordFormatter.text(KeyChord(keyCode: 126, modifiers: ctrl), keyName: name("x")) == "⌃↑")
    }

    @Test func formatterFunctionKeys() {
        #expect(ChordFormatter.text(KeyChord(keyCode: 122, modifiers: ctrl), keyName: name("x")) == "⌃F1")
        #expect(ChordFormatter.text(KeyChord(keyCode: 79, modifiers: ctrl), keyName: name("x")) == "⌃F18")
        #expect(ChordFormatter.text(KeyChord(keyCode: 90, modifiers: opt), keyName: name("x")) == "⌥F20")
    }

    @Test func formatterNilKeyNameShowsKeyCode() {
        #expect(ChordFormatter.text(KeyChord(keyCode: 38, modifiers: ctrl), keyName: name(nil)) == "⌃#38")
    }
}
