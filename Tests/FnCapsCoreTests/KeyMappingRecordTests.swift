import Foundation
import Testing
@testable import FnCapsCore

/// 가짜 키보드. 시스템에 닿지 않는다.
final class FakeKeyboard: KeyboardDevice {
    let registryID: UInt64
    var mappings: [KeyMapping]
    var writes = 0
    var failWrite = false
    var failRead = false
    /// true면 쓰기가 성공처럼 보이지만 값이 바뀌지 않는다(다시 읽기 실패 흉내).
    var ignoreWrites = false
    var onWrite: (() -> Void)?

    init(id: UInt64, mappings: [KeyMapping] = []) {
        registryID = id
        self.mappings = mappings
    }

    struct Failure: Error {}

    func readMappings() throws -> [KeyMapping] {
        if failRead { throw Failure() }
        return mappings
    }

    func writeMappings(_ m: [KeyMapping]) throws {
        writes += 1
        onWrite?()
        if failWrite { throw Failure() }
        if !ignoreWrites { mappings = m }
    }
}

private let caps = CapsKey.capsLockUsage
private let f18 = CapsKey.f18.usage
private let f19: UInt64 = 0x70000006E
private let other = KeyMapping(src: 0x700000064, dst: 0x700000035)

private func manager(_ d: UserDefaults, boot: String = "boot-1") -> KeyMappingManager {
    KeyMappingManager(defaults: d, bootSession: boot)
}

@Suite struct KeyMappingRecordTests {
    @Test func mergeKeepsOtherMappings() {
        let kb = FakeKeyboard(id: 1, mappings: [other])
        let r = manager(MemoryDefaults()).apply(devices: [kb], target: f18)
        #expect(r.results[1] == .ok)
        #expect(KeyMappingOps.sameSet(kb.mappings, [other, KeyMapping(src: caps, dst: f18)]))
    }

    @Test func conflictWritesNothing() {
        let kb = FakeKeyboard(id: 1, mappings: [KeyMapping(src: 0x700000064, dst: f18)])
        let r = manager(MemoryDefaults()).apply(devices: [kb], target: f18)
        #expect(r.results[1] == .conflict)
        #expect(kb.writes == 0)
    }

    @Test func otherCapsMappingIsNotOverwritten() {
        let kb = FakeKeyboard(id: 1, mappings: [KeyMapping(src: caps, dst: 0x700000029)])
        let d = MemoryDefaults()
        let m = manager(d)
        let r = m.apply(devices: [kb], target: f18)
        #expect(r.results[1] == .capsTaken)
        #expect(r.anyCapsTaken)
        #expect(kb.writes == 0)
        #expect(m.hasRecords == false)
    }

    @Test func recordIsSavedBeforeWrite() {
        let d = MemoryDefaults()
        let m = manager(d)
        let kb = FakeKeyboard(id: 7, mappings: [KeyMapping(src: other.src, dst: other.dst)])
        var seen: KeyMappingRecord?
        kb.onWrite = { seen = m.loadRecords()["7"] }
        _ = m.apply(devices: [kb], target: f18)
        #expect(seen == KeyMappingRecord(original: nil, target: f18, pendingTarget: f18, away: false))
        #expect(m.loadRecords()["7"]?.pendingTarget == nil)
    }

    @Test func existingF18WithoutRecordIsKeptAsOriginalAndRestored() {
        // CR-01: 기록 없이 Caps가 이미 F18을 내면 사용자의 원래 값이다. 복원이 그 값을 돌려놓는다.
        let kb = FakeKeyboard(id: 1, mappings: [other, KeyMapping(src: caps, dst: f18)])
        let m = manager(MemoryDefaults())
        let a = m.apply(devices: [kb], target: f18)
        #expect(a.allApplied)
        #expect(m.loadRecords()["1"]?.original == f18)
        let r = m.restore(devices: [kb])
        #expect(r.restoreComplete)
        #expect(KeyMappingOps.sameSet(kb.mappings, [other, KeyMapping(src: caps, dst: f18)]))
        #expect(m.hasRecords == false)
    }

    @Test func existingF18KeepsOriginalAcrossReapplyWithRecord() {
        let kb = FakeKeyboard(id: 1, mappings: [KeyMapping(src: caps, dst: f18)])
        let d = MemoryDefaults()
        _ = manager(d).apply(devices: [kb], target: f18)
        // 새 실행: 기록이 있으므로 original은 그대로다.
        let m2 = manager(d)
        _ = m2.apply(devices: [kb], target: f18)
        #expect(m2.loadRecords()["1"]?.original == f18)
    }

    @Test func restoreReturnsToOriginalCapsMapping() {
        let orig: UInt64 = 0x700000039 + 1
        // 원래 Caps가 다른 값을 낸다 -> capsTaken이라 덮어쓰지 않는다. 원래 값 복원은 기록 있는 경우로 시험한다.
        let kb = FakeKeyboard(id: 1, mappings: [KeyMapping(src: caps, dst: orig)])
        let d = MemoryDefaults()
        // 앞 실행 기록: original = orig, target = f18, 지금 Caps = f18
        let rec = KeyMappingRecord(original: orig, target: f18)
        d.set(["1": try! JSONEncoder().encode(rec)], forKey: KeyMappingManager.recordsKey)
        kb.mappings = [KeyMapping(src: caps, dst: f18)]
        let m = manager(d)
        let r = m.restore(devices: [kb])
        #expect(r.results[1] == .ok)
        #expect(kb.mappings == [KeyMapping(src: caps, dst: orig)])
        #expect(m.hasRecords == false)
    }

    @Test func readbackMismatchRevertsAndFails() {
        let kb = FakeKeyboard(id: 1, mappings: [other])
        kb.ignoreWrites = true
        let m = manager(MemoryDefaults())
        let r = m.apply(devices: [kb], target: f18)
        #expect(r.results[1] == .failed)
        #expect(KeyMappingOps.sameSet(kb.mappings, [other]))
        #expect(kb.writes == 2)  // 적용 시도 + 되돌림 시도
        #expect(m.hasRecords == false)
    }

    /// WR-04: 쓰기가 실패하고 되돌리기가 성공해도, 쓰기 전 기록이 있었으면 지우지 않는다.
    @Test func failedWriteAfterRecordedMappingKeepsRecord() {
        let kb = FakeKeyboard(id: 1, mappings: [KeyMapping(src: caps, dst: f18)])
        let d = MemoryDefaults()
        let rec = KeyMappingRecord(original: nil, target: f18)
        d.set(["1": try! JSONEncoder().encode(rec)], forKey: KeyMappingManager.recordsKey)
        let m = manager(d)
        kb.failWrite = true
        let r = m.apply(devices: [kb], target: f19)
        #expect(r.results[1] == .failed)
        #expect(m.loadRecords()["1"]?.target == f18)
        #expect(m.loadRecords()["1"]?.pendingTarget == nil)
        kb.failWrite = false
        // 기록이 남아 있으니 Caps -> F18은 남의 매핑이 아니라 우리 것이다.
        #expect(m.check(devices: [kb], target: f18).results[1] == .ok)
        #expect(m.restore(devices: [kb]).results[1] == .ok)
        #expect(KeyMappingOps.capsOutput(kb.mappings) == nil)
    }

    @Test func oneKeyboardFailureDoesNotBlockTheOther() {
        let bad = FakeKeyboard(id: 1)
        bad.failWrite = true
        let good = FakeKeyboard(id: 2)
        let r = manager(MemoryDefaults()).apply(devices: [bad, good], target: f18)
        #expect(r.results[1] == .failed)
        #expect(r.results[2] == .ok)
        #expect(good.mappings == [KeyMapping(src: caps, dst: f18)])
        #expect(r.allApplied == false)
    }

    @Test func restoreOnlyWhenCapsOutputsOurTarget() {
        let m = manager(MemoryDefaults())
        let kb = FakeKeyboard(id: 1)
        _ = m.apply(devices: [kb], target: f18)
        // 사용자가 그동안 Caps를 다른 값으로 바꿨다.
        kb.mappings = [KeyMapping(src: caps, dst: 0x700000029)]
        let before = kb.writes
        let r = m.restore(devices: [kb])
        #expect(kb.writes == before)
        #expect(r.results[1] == .ok)
        #expect(kb.mappings == [KeyMapping(src: caps, dst: 0x700000029)])
        #expect(m.hasRecords == false)
    }

    @Test func failedRestoreKeepsRecord() {
        let m = manager(MemoryDefaults())
        let kb = FakeKeyboard(id: 1)
        _ = m.apply(devices: [kb], target: f18)
        kb.ignoreWrites = true
        let r = m.restore(devices: [kb])
        #expect(r.results[1] == .failed)
        #expect(r.restoreComplete == false)
        #expect(m.hasRecords)
    }

    @Test func comparisonIgnoresOrder() {
        let a = [KeyMapping(src: 1, dst: 2), KeyMapping(src: 3, dst: 4)]
        #expect(KeyMappingOps.sameSet(a, a.reversed()))
        #expect(KeyMappingOps.sameSet(a, [KeyMapping(src: 1, dst: 2)]) == false)
    }

    @Test func newManagerResumesAfterForceKill() {
        let d = MemoryDefaults()
        let orig: UInt64 = 0x700000029
        let kb = FakeKeyboard(id: 1)
        // 앞 실행: original = orig, 쓰기 직후 강제 종료(pendingTarget 남음)
        let rec = KeyMappingRecord(original: orig, target: f18, pendingTarget: f18)
        d.set(["1": try! JSONEncoder().encode(rec)], forKey: KeyMappingManager.recordsKey)
        d.set("boot-1", forKey: KeyMappingManager.bootKey)
        kb.mappings = [KeyMapping(src: caps, dst: f18)]
        let m2 = manager(d)
        let r = m2.apply(devices: [kb], target: f18)
        #expect(r.results[1] == .ok)
        #expect(m2.loadRecords()["1"]?.original == orig)  // F18을 원래 값으로 저장하지 않는다
        #expect(m2.loadRecords()["1"]?.pendingTarget == nil)
        _ = m2.restore(devices: [kb])
        #expect(kb.mappings == [KeyMapping(src: caps, dst: orig)])
    }

    @Test func secondApplyWithSameTargetIsUnchanged() {
        let m = manager(MemoryDefaults())
        let kb = FakeKeyboard(id: 1)
        _ = m.apply(devices: [kb], target: f18)
        let w = kb.writes
        let r = m.apply(devices: [kb], target: f18)
        #expect(r.results[1] == .unchanged)
        #expect(kb.writes == w)
        #expect(r.allApplied)
    }

    @Test func bootSessionChangeClearsRecords() {
        let d = MemoryDefaults()
        let kb = FakeKeyboard(id: 1)
        _ = manager(d, boot: "boot-1").apply(devices: [kb], target: f18)
        #expect(manager(d, boot: "boot-1").hasRecords)
        #expect(manager(d, boot: "boot-2").hasRecords == false)
    }

    @Test func differentTargetKeepsOriginal() {
        let d = MemoryDefaults()
        let orig: UInt64 = 0x700000029
        let rec = KeyMappingRecord(original: orig, target: f18)
        d.set(["1": try! JSONEncoder().encode(rec)], forKey: KeyMappingManager.recordsKey)
        let kb = FakeKeyboard(id: 1, mappings: [KeyMapping(src: caps, dst: f18)])
        let m = manager(d)
        let r = m.apply(devices: [kb], target: f19)
        #expect(r.results[1] == .ok)
        #expect(m.loadRecords()["1"]?.original == orig)
        #expect(m.loadRecords()["1"]?.target == f19)
    }

    // MARK: A1-02 F 키를 바꾸는 도중 강제 종료

    private static let originals: [UInt64?] = [nil, 0x700000029]

    /// 앞 실행이 끝낸 상태(Caps -> `from`, 원래 값 `original`)에서 `to`로 바꾸다 쓰기 직전에 죽은 저장소.
    private func storeKilledWhileChanging(
        original: UInt64?, from: UInt64 = f18, to: UInt64 = f19
    ) -> MemoryDefaults {
        let d = MemoryDefaults()
        d.set(["1": try! JSONEncoder().encode(KeyMappingRecord(original: original, target: from))],
              forKey: KeyMappingManager.recordsKey)
        return killedStore(d, device: [KeyMapping(src: caps, dst: from)], applying: to)
    }

    /// `device` 상태의 키보드에 `target`을 적용하다 첫 쓰기 순간에 저장소를 복제한다.
    private func killedStore(
        _ d: MemoryDefaults, device: [KeyMapping], applying target: UInt64
    ) -> MemoryDefaults {
        let snap = MemoryDefaults()
        let kb = FakeKeyboard(id: 1, mappings: device)
        var copied = false
        kb.onWrite = {
            guard !copied else { return }
            copied = true
            snap.store = d.store
        }
        #expect(manager(d).apply(devices: [kb], target: target).results[1] == .ok)
        #expect(copied)
        return snap
    }

    private func copy(_ d: MemoryDefaults) -> MemoryDefaults {
        let c = MemoryDefaults()
        c.store = d.store
        return c
    }

    private func expectRecovered(
        _ snap: MemoryDefaults, device dst: UInt64, original: UInt64?, target: UInt64
    ) {
        let restored = original.map { [KeyMapping(src: caps, dst: $0)] } ?? []
        // 바로 복원
        let d1 = copy(snap)
        let kb1 = FakeKeyboard(id: 1, mappings: [KeyMapping(src: caps, dst: dst)])
        let m1 = manager(d1)
        #expect(!m1.check(devices: [kb1], target: target).anyCapsTaken)
        #expect(m1.restore(devices: [kb1]).restoreComplete)
        #expect(kb1.mappings == restored)
        #expect(!m1.hasRecords)
        // 다시 적용한 뒤 복원
        let d2 = copy(snap)
        let kb2 = FakeKeyboard(id: 1, mappings: [KeyMapping(src: caps, dst: dst)])
        let m2 = manager(d2)
        #expect(m2.apply(devices: [kb2], target: target).results[1] == .ok)
        #expect(m2.loadRecords()["1"] == KeyMappingRecord(original: original, target: target))
        #expect(m2.restore(devices: [kb2]).restoreComplete)
        #expect(kb2.mappings == restored)
        #expect(!m2.hasRecords)
    }

    @Test(arguments: originals)
    func changedKeyCrashBeforeWriteStillRestoresOriginal(original: UInt64?) {
        let snap = storeKilledWhileChanging(original: original)
        #expect(manager(copy(snap)).loadRecords()["1"]
            == KeyMappingRecord(original: original, target: f18, pendingTarget: f19))
        expectRecovered(snap, device: f18, original: original, target: f19)
    }

    @Test(arguments: originals)
    func changedKeyCrashAfterWriteStillRestoresOriginal(original: UInt64?) {
        // 쓰기는 끝났으나 확인 저장 전에 죽었다: 장치는 새 값, 기록은 쓰기 전 그대로다.
        let snap = storeKilledWhileChanging(original: original)
        expectRecovered(snap, device: f19, original: original, target: f19)
    }

    @Test(arguments: originals)
    func changedKeyCrashTwiceInARowStillRestoresOriginal(original: UInt64?) {
        // F18 -> F19를 쓰고 죽은 뒤, F19 -> F17로 바꾸다 쓰기 직전에 또 죽는다.
        // 기록은 장치에 실제로 있는 F19를 target으로 지켜야 한다.
        let f17 = CapsKey.candidates[2].usage
        let first = storeKilledWhileChanging(original: original)
        let second = killedStore(first, device: [KeyMapping(src: caps, dst: f19)], applying: f17)
        #expect(manager(copy(second)).loadRecords()["1"]
            == KeyMappingRecord(original: original, target: f19, pendingTarget: f17))
        expectRecovered(second, device: f19, original: original, target: f17)
        expectRecovered(second, device: f17, original: original, target: f17)
    }

    @Test func crashBeforeWriteWhileReturningFromAwayKeepsOriginal() {
        // 부재 중에는 Caps가 원래 값(Esc)을 낸다. 복귀 쓰기 직전에 죽어도 그 값을 남의 매핑으로 보지 않는다.
        let esc: UInt64 = 0x700000029
        let d = MemoryDefaults()
        d.set(["1": try! JSONEncoder().encode(KeyMappingRecord(original: esc, target: f18, away: true))],
              forKey: KeyMappingManager.recordsKey)
        let snap = killedStore(d, device: [KeyMapping(src: caps, dst: esc)], applying: f18)
        // 정상으로 끝난 쪽은 away가 지워진다.
        #expect(manager(d).loadRecords()["1"]?.away == false)
        expectRecoveredFromAway(snap, original: esc)
    }

    private func expectRecoveredFromAway(_ snap: MemoryDefaults, original: UInt64) {
        let untouched = [KeyMapping(src: caps, dst: original)]
        let kb1 = FakeKeyboard(id: 1, mappings: untouched)
        let m1 = manager(copy(snap))
        #expect(!m1.check(devices: [kb1], target: f18).anyCapsTaken)
        #expect(m1.restore(devices: [kb1]).restoreComplete)
        #expect(kb1.mappings == untouched)
        #expect(!m1.hasRecords)
        let kb2 = FakeKeyboard(id: 1, mappings: untouched)
        let m2 = manager(copy(snap))
        #expect(m2.apply(devices: [kb2], target: f18).results[1] == .ok)
        #expect(m2.loadRecords()["1"] == KeyMappingRecord(original: original, target: f18))
        #expect(m2.restore(devices: [kb2]).restoreComplete)
        #expect(kb2.mappings == untouched)
    }

    // MARK: 복원과 열거

    @Test func recordForMissingKeyboardIsDroppedAndNotCountedAsFailure() {
        let m = manager(MemoryDefaults())
        let a = FakeKeyboard(id: 1)
        let b = FakeKeyboard(id: 2)
        _ = m.apply(devices: [a, b], target: f18)
        let r = m.restore(devices: [a])
        #expect(r.restoreComplete)
        #expect(r.droppedRecords == [2])
        #expect(a.mappings.isEmpty)
        #expect(m.loadRecords()["2"] == nil)
    }

    @Test func emptyEnumerationKeepsRecordsAndFails() {
        let m = manager(MemoryDefaults())
        let a = FakeKeyboard(id: 1)
        _ = m.apply(devices: [a], target: f18)
        let r = m.restore(devices: [])
        #expect(r.enumerationFailed)
        #expect(r.restoreComplete == false)
        #expect(m.hasRecords)
        let r2 = m.restore(devices: nil)
        #expect(r2.enumerationFailed)
        #expect(m.hasRecords)
    }

    @Test func noRecordsAndNoKeyboardsIsNotAFailure() {
        let m = manager(MemoryDefaults())
        #expect(m.restore(devices: nil).restoreComplete)
        #expect(m.restore(devices: []).restoreComplete)
    }
}

@Suite struct KeyMappingCheckTests {
    @Test func checkNeverWrites() {
        let m = manager(MemoryDefaults())
        let free = FakeKeyboard(id: 1)
        let taken = FakeKeyboard(id: 2, mappings: [KeyMapping(src: caps, dst: 0x700000029)])
        let clash = FakeKeyboard(id: 3, mappings: [KeyMapping(src: 0x700000064, dst: f18)])
        let r = m.check(devices: [free, taken, clash], target: f18)
        #expect(r.results[1] == .ok)
        #expect(r.results[2] == .capsTaken)
        #expect(r.results[3] == .conflict)
        #expect(free.writes + taken.writes + clash.writes == 0)
        #expect(m.hasRecords == false)
    }
}

@Suite struct KeyMappingLifecycleTests {
    private let esc: UInt64 = 0x700000029

    @Test func awayRoundTripKeepsRecordAndOriginal() {
        let d = MemoryDefaults()
        let m = manager(d)
        let kb = FakeKeyboard(id: 1, mappings: [other])
        #expect(m.apply(devices: [kb], target: f18).results[1] == .ok)
        let away = m.markAway(devices: [kb])
        #expect(away.results[1] == .ok)
        #expect(KeyMappingOps.sameSet(kb.mappings, [other]))  // Caps가 원래대로
        let rec = m.loadRecords()["1"]
        #expect(rec?.away == true)
        #expect(rec?.original == nil)
        #expect(m.hasRecords)
        // 복귀: 재적용하면 away가 지워지고 original이 그대로다.
        #expect(m.apply(devices: [kb], target: f18).results[1] == .ok)
        #expect(m.loadRecords()["1"]?.away == false)
        #expect(m.loadRecords()["1"]?.original == nil)
        #expect(KeyMappingOps.sameSet(kb.mappings, [other, KeyMapping(src: caps, dst: f18)]))
    }

    @Test func awayWithNonNilOriginalReturnsItAndKeepsIt() {
        let d = MemoryDefaults()
        let rec = KeyMappingRecord(original: esc, target: f18)
        d.set(["1": try! JSONEncoder().encode(rec)], forKey: KeyMappingManager.recordsKey)
        d.set("boot-1", forKey: KeyMappingManager.bootKey)
        let kb = FakeKeyboard(id: 1, mappings: [KeyMapping(src: caps, dst: f18)])
        let m = manager(d)
        #expect(m.markAway(devices: [kb]).results[1] == .ok)
        #expect(kb.mappings == [KeyMapping(src: caps, dst: esc)])
        // 원래 값이 나오는 것은 남의 매핑이 아니다: 점유로 보지 않고 original을 잇는다.
        #expect(m.check(devices: [kb], target: f18).results[1] == .ok)
        #expect(m.apply(devices: [kb], target: f18).results[1] == .ok)
        #expect(m.loadRecords()["1"]?.original == esc)
        _ = m.restore(devices: [kb])
        #expect(kb.mappings == [KeyMapping(src: caps, dst: esc)])
    }

    @Test func otherUsersF18DuringAwayIsNeverStoredAsOriginal() {
        let d = MemoryDefaults()
        let m = manager(d)
        let kb = FakeKeyboard(id: 1)
        _ = m.apply(devices: [kb], target: f18)
        _ = m.markAway(devices: [kb])
        // 다른 사용자 세션이 같은 값을 만들어 두었다.
        kb.mappings = [KeyMapping(src: caps, dst: f18)]
        _ = m.apply(devices: [kb], target: f18)
        #expect(m.loadRecords()["1"]?.original == nil)
        _ = m.restore(devices: [kb])
        #expect(kb.mappings.isEmpty)
    }

    @Test func awayWithoutRecordsOrKeyboardsWritesNothing() {
        let m = manager(MemoryDefaults())
        let kb = FakeKeyboard(id: 1)
        #expect(m.markAway(devices: [kb]).results.isEmpty)
        #expect(kb.writes == 0)
        _ = m.apply(devices: [kb], target: f18)
        #expect(m.markAway(devices: []).enumerationFailed)
        #expect(m.markAway(devices: nil).enumerationFailed)
        #expect(m.hasRecords)
    }

    @Test func awayWriteFailureKeepsRecordNotAway() {
        let m = manager(MemoryDefaults())
        let kb = FakeKeyboard(id: 1)
        _ = m.apply(devices: [kb], target: f18)
        kb.failWrite = true
        #expect(m.markAway(devices: [kb]).results[1] == .failed)
        #expect(m.loadRecords()["1"]?.away == false)
    }

    @Test func bootChangeClearsMappingRecordsButKeepsShortcutBackup() {
        let d = MemoryDefaults()
        let p = FakePrefs(hotkey60: ["enabled": true, "value": ["type": "standard", "parameters": [32, 49, 262144]] as [String: Any]])
        let s = ShortcutManager(defaults: d, prefs: p.prefs, now: { 0 })
        var ok = false
        s.apply(keyCode: 79) { ok = $0 }
        #expect(ok)
        let kb = FakeKeyboard(id: 1)
        _ = manager(d, boot: "boot-1").apply(devices: [kb], target: f18)
        let rec = KeyMappingRecord(original: nil, target: f18, pendingTarget: f18)
        d.set(["1": try! JSONEncoder().encode(rec)], forKey: KeyMappingManager.recordsKey)
        let after = manager(d, boot: "boot-2")
        #expect(after.hasRecords == false)
        let s2 = ShortcutManager(defaults: d, prefs: p.prefs, now: { 0 })
        #expect(s2.hasStoredState)
        #expect(d.bool(forKey: ShortcutManager.backedUpKey))
        #expect(d.data(forKey: ShortcutManager.originalKey) != nil)
    }

    @Test func rebootWithoutAppThenRestoreWritesNoMappingAndReturnsShortcut() {
        let d = MemoryDefaults()
        let user: [String: Any] = ["enabled": true, "value": ["type": "standard", "parameters": [32, 49, 262144]] as [String: Any]]
        let p = FakePrefs(hotkey60: user)
        let s = ShortcutManager(defaults: d, prefs: p.prefs, now: { 0 })
        var ok = false
        s.apply(keyCode: 79) { ok = $0 }
        #expect(ok)
        // 재부팅: 매핑은 사라지고, 기록은 부트 변경으로 지워진다.
        let kb = FakeKeyboard(id: 1)
        let m = manager(d, boot: "boot-9")
        let w = kb.writes
        #expect(m.restore(devices: [kb]).restoreComplete)
        #expect(kb.writes == w)
        var restored = false
        ShortcutManager(defaults: d, prefs: p.prefs, now: { 0 }).restore(force: true) { restored = $0 }
        #expect(restored)
        #expect(NSDictionary(dictionary: p.entry60 ?? [:]).isEqual(to: user))
    }

    @Test func warnsOnlyAfterThreeConsecutiveFailuresAndSuccessResets() {
        let m = manager(MemoryDefaults())
        let kb = FakeKeyboard(id: 1)
        kb.failWrite = true
        #expect(m.apply(devices: [kb], target: f18).shouldWarn == false)
        #expect(m.apply(devices: [kb], target: f18).shouldWarn == false)
        #expect(m.apply(devices: [kb], target: f18).shouldWarn)
        kb.failWrite = false
        let r = m.apply(devices: [kb], target: f18)
        #expect(r.results[1] == .ok)
        #expect(r.shouldWarn == false)
        // 성공 뒤 횟수는 0이다: 다시 실패 두 번까지는 경고하지 않는다.
        let m2 = manager(MemoryDefaults())
        let kb2 = FakeKeyboard(id: 2)
        kb2.failWrite = true
        _ = m2.apply(devices: [kb2], target: f18)
        _ = m2.apply(devices: [kb2], target: f18)
        kb2.failWrite = false
        _ = m2.apply(devices: [kb2], target: f18)
        kb2.failWrite = true
        kb2.mappings = []
        #expect(m2.apply(devices: [kb2], target: f18).shouldWarn == false)
    }

    @Test func newKeyboardGetsAppliedAndExistingOneIsNotWritten() {
        let m = manager(MemoryDefaults())
        let a = FakeKeyboard(id: 1)
        _ = m.apply(devices: [a], target: f18)
        let w = a.writes
        let b = FakeKeyboard(id: 2)
        let r = m.apply(devices: [a, b], target: f18)
        #expect(r.results[1] == .unchanged)
        #expect(r.results[2] == .ok)
        #expect(a.writes == w)
        #expect(b.mappings == [KeyMapping(src: caps, dst: f18)])
    }
}
