import Foundation
import Testing
@testable import FnCapsCore

/// 업데이트 흐름의 진입·지연·창 표시 규칙(A2-04, A2-05, A2-08). 네트워크와 타이머는 쓰지 않는다.
@Suite struct UpdateFlowPolicyTests {
    private let now = Date(timeIntervalSince1970: 1_800_000_000)

    // MARK: A2-04 설치 중복과 늦은 확인

    @Test func availableWithoutInstallerCanStart() {
        #expect(!UpdateFlowPolicy.isBusy(phase: .available, hasActiveInstaller: false))
        #expect(UpdateFlowPolicy.canStartInstall(phase: .available, hasActiveInstaller: false))
    }

    /// 요청 직후, 첫 단계 알림이 오기 전에도 바로 막는다.
    @Test func requestedInstallBlocksBeforeFirstStage() {
        #expect(UpdateFlowPolicy.isInstalling(phase: .available, hasActiveInstaller: true))
        #expect(UpdateFlowPolicy.isBusy(phase: .available, hasActiveInstaller: true))
        #expect(!UpdateFlowPolicy.canStartInstall(phase: .available, hasActiveInstaller: true))
        #expect(!UpdateFlowPolicy.shouldApplyCheckResult(phase: .available, hasActiveInstaller: true))
    }

    /// 사전 검사가 실패하면 다시 설치를 요청할 수 있다.
    @Test func preflightFailureAllowsRetry() {
        #expect(!UpdateFlowPolicy.isBusy(phase: .installFailed, hasActiveInstaller: false))
        #expect(UpdateFlowPolicy.canStartInstall(phase: .installFailed, hasActiveInstaller: false))
        #expect(UpdateFlowPolicy.shouldApplyCheckResult(phase: .installFailed, hasActiveInstaller: false))
    }

    /// 설치가 성공해 설치기를 놓은 뒤(.installing, 설치기 없음)에도 종료까지 막는다.
    @Test(arguments: [UpdatePhaseKind.downloading, .verifying, .installing], [true, false])
    func installStagesStayBusy(phase: UpdatePhaseKind, active: Bool) {
        #expect(UpdateFlowPolicy.isBusy(phase: phase, hasActiveInstaller: active))
        #expect(!UpdateFlowPolicy.canStartInstall(phase: phase, hasActiveInstaller: active))
        #expect(!UpdateFlowPolicy.shouldApplyCheckResult(phase: phase, hasActiveInstaller: active))
    }

    @Test(arguments: [UpdatePhaseKind.idle, .checking, .settled], [true, false])
    func nothingToInstallCannotStart(phase: UpdatePhaseKind, active: Bool) {
        #expect(!UpdateFlowPolicy.canStartInstall(phase: phase, hasActiveInstaller: active))
    }

    /// 확인 중은 바쁜 상태지만, 그 확인의 응답은 받아야 한다.
    @Test func checkingIsBusyButAcceptsItsResult() {
        #expect(UpdateFlowPolicy.isBusy(phase: .checking, hasActiveInstaller: false))
        #expect(!UpdateFlowPolicy.isInstalling(phase: .checking, hasActiveInstaller: false))
        #expect(UpdateFlowPolicy.shouldApplyCheckResult(phase: .checking, hasActiveInstaller: false))
    }

    @Test(arguments: [UpdatePhaseKind.rolledBack, .rollbackFailed])
    func rolledBackCanStartOnlyOnce(phase: UpdatePhaseKind) {
        #expect(UpdateFlowPolicy.canStartInstall(phase: phase, hasActiveInstaller: false))
        #expect(!UpdateFlowPolicy.canStartInstall(phase: phase, hasActiveInstaller: true))
    }

    // MARK: A2-05 되돌림 안내 보호

    /// 확인 기록 없음, 기한 지남, 10초 남음, 미래 시각 모두 하루 뒤로 미룬다.
    @Test(arguments: [UpdatePhaseKind.rolledBack, .rollbackFailed, .installFailed])
    func failureNoticeDelaysAutomaticCheck(phase: UpdatePhaseKind) {
        let almostDue = now.addingTimeInterval(-(UpdateCheck.interval - 10))
        #expect(UpdateCheck.nextCheckDelay(lastChecked: almostDue, now: now) == 10)
        let cases: [Date?] = [
            nil, now.addingTimeInterval(-UpdateCheck.interval), almostDue, now.addingTimeInterval(3_600),
        ]
        #expect(UpdateCheck.interval > 0)
        for lastChecked in cases {
            #expect(UpdateFlowPolicy.automaticCheckDelay(lastChecked: lastChecked, now: now, phase: phase)
                == UpdateCheck.interval)
        }
    }

    @Test(arguments: [UpdatePhaseKind.idle, .available, .settled])
    func ordinaryPhaseKeepsExistingDelay(phase: UpdatePhaseKind) {
        let cases: [Date?] = [
            nil, now.addingTimeInterval(-3_600), now.addingTimeInterval(-23 * 3_600),
            now.addingTimeInterval(-24 * 3_600), now.addingTimeInterval(3_600),
        ]
        for lastChecked in cases {
            #expect(UpdateFlowPolicy.automaticCheckDelay(lastChecked: lastChecked, now: now, phase: phase)
                == UpdateCheck.nextCheckDelay(lastChecked: lastChecked, now: now))
        }
    }

    // MARK: A2-08 자동 확인을 끈 뒤의 중요 창

    private func publishes(automatic: Bool = true, enabled: Bool, started: UInt64, current: UInt64) -> Bool {
        UpdateFlowPolicy.shouldPublishImportantOffer(
            automatic: automatic, autoCheckEnabled: enabled,
            startedGeneration: started, currentGeneration: current)
    }

    @Test func automaticResultInSameGenerationPublishes() {
        #expect(publishes(enabled: true, started: 0, current: 0))
    }

    @Test func turnedOffDuringCheckDoesNotPublish() {
        #expect(!publishes(enabled: false, started: 0, current: 0))
        #expect(!publishes(enabled: false, started: 0, current: 1))
    }

    /// 껐다가 다시 켠 경우에도 끄기 전에 시작한 응답은 창을 열지 않는다.
    @Test func turnedOffAndOnAgainDoesNotPublishOldResult() {
        #expect(!publishes(enabled: true, started: 0, current: 2))
        #expect(!publishes(enabled: true, started: 0, current: 1))
        #expect(publishes(enabled: true, started: 1, current: 1))
    }

    @Test(arguments: [true, false], [UInt64(0), 1])
    func manualCheckNeverPublishes(enabled: Bool, current: UInt64) {
        #expect(!publishes(automatic: false, enabled: enabled, started: 0, current: current))
    }
}
