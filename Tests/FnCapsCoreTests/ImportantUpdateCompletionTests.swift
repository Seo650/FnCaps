import Foundation
import Testing
@testable import FnCapsCore

/// 중요 업데이트 완료 팝업의 1회 표시 판정(quick 261231-nfw).
/// 중요 업데이트 창에서 시작한 설치가 성공해 영수증을 쓴 실행에서만, 대상 버전이 현재 버전과 같을 때만 참이다.
@Suite struct ImportantUpdateCompletionTests {
    private let key = ImportantUpdateCompletion.pendingVersionKey

    @Test func showsOnceAfterImportantUpdateWithReceipt() {
        let defaults = MemoryDefaults()
        ImportantUpdateCompletion.recordPending(defaults: defaults, targetVersion: "0.9.7")
        #expect(ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.7", receiptWritten: true))
        #expect(defaults.object(forKey: key) == nil)
        // 바로 이어 같은 버전으로 다시 켜도 두 번째 호출은 거짓이다.
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.7", receiptWritten: true))
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.7", receiptWritten: false))
    }

    @Test func doesNotShowOnNormalRelaunchWithoutReceipt() {
        let defaults = MemoryDefaults()
        ImportantUpdateCompletion.recordPending(defaults: defaults, targetVersion: "0.9.7")
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.7", receiptWritten: false))
        // 표지가 지워져 다음 실행에 남지 않는다.
        #expect(defaults.object(forKey: key) == nil)
    }

    @Test func doesNotShowAfterNormalUpdateWithoutPending() {
        let defaults = MemoryDefaults()
        // 일반 설정 창 업데이트나 0.9.5 → 0.9.6처럼 대기 표지를 남기지 않던 시점의 업데이트다.
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.6", receiptWritten: true))
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.6", receiptWritten: false))
    }

    @Test func doesNotShowAfterRollbackToOlderVersion() {
        let defaults = MemoryDefaults()
        ImportantUpdateCompletion.recordPending(defaults: defaults, targetVersion: "0.9.7")
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.6", receiptWritten: false))
        #expect(defaults.object(forKey: key) == nil)
        ImportantUpdateCompletion.recordPending(defaults: defaults, targetVersion: "0.9.7")
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.6", receiptWritten: true))
        #expect(defaults.object(forKey: key) == nil)
    }

    @Test func clearPendingRemovesStoredVersion() {
        let defaults = MemoryDefaults()
        ImportantUpdateCompletion.recordPending(defaults: defaults, targetVersion: "0.9.7")
        // 설치 실패·일반 업데이트 시작 때 부른다.
        ImportantUpdateCompletion.clearPending(defaults: defaults)
        #expect(defaults.object(forKey: key) == nil)
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.7", receiptWritten: true))
    }

    @Test func corruptOrInvalidPendingValueIsClearedAndIgnored() {
        for raw in ["abc", "", "1.2.3.4"] {
            let defaults = MemoryDefaults()
            defaults.set(raw, forKey: key)
            #expect(!ImportantUpdateCompletion.consumeIfEligible(
                defaults: defaults, currentVersion: raw, receiptWritten: true))
            #expect(defaults.object(forKey: key) == nil)
        }
        let defaults = MemoryDefaults()
        defaults.set(123, forKey: key)
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: defaults, currentVersion: "0.9.7", receiptWritten: true))
        #expect(defaults.object(forKey: key) == nil)
        // 잘못된 대상 버전은 기록하지 않고, 남아 있던 표지도 지운다.
        ImportantUpdateCompletion.recordPending(defaults: defaults, targetVersion: "0.9.7")
        ImportantUpdateCompletion.recordPending(defaults: defaults, targetVersion: "abc")
        #expect(defaults.object(forKey: key) == nil)
        // 저장소가 없으면 어느 동작도 참이 아니다.
        #expect(!ImportantUpdateCompletion.consumeIfEligible(
            defaults: nil, currentVersion: "0.9.7", receiptWritten: true))
    }
}
