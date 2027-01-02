import Foundation

/// `UpdateController.Phase`의 흐름 판정용 요약(A2-04, A2-05, A2-08).
public enum UpdatePhaseKind: Equatable, Sendable {
    case idle
    case checking
    case available
    /// 최신·릴리스 없음·한도 초과·확인 실패처럼 설치를 바로 시작할 수 없는 완료 상태.
    case settled
    case downloading
    case verifying
    case installing
    case installFailed
    case rolledBack
    case rollbackFailed
}

/// `UpdateController`의 진입·지연·창 표시 규칙을 순수 함수로 분리한다.
public enum UpdateFlowPolicy {
    /// 설치가 요청돼 진행 중인지(사전 검사 포함, A2-04).
    public static func isInstalling(phase: UpdatePhaseKind, hasActiveInstaller: Bool) -> Bool {
        if hasActiveInstaller { return true }
        switch phase {
        case .downloading, .verifying, .installing:
            return true
        default:
            return false
        }
    }

    /// 확인 또는 설치가 진행 중인지(A2-04).
    public static func isBusy(phase: UpdatePhaseKind, hasActiveInstaller: Bool) -> Bool {
        phase == .checking || isInstalling(phase: phase, hasActiveInstaller: hasActiveInstaller)
    }

    /// 새 설치 요청을 받아들일 수 있는지(A2-04).
    public static func canStartInstall(phase: UpdatePhaseKind, hasActiveInstaller: Bool) -> Bool {
        guard !isBusy(phase: phase, hasActiveInstaller: hasActiveInstaller) else { return false }
        switch phase {
        case .available, .installFailed, .rolledBack, .rollbackFailed:
            return true
        default:
            return false
        }
    }

    /// 확인 응답(`apply`)이 현재 상태를 갱신해도 되는지(A2-04).
    /// 설치가 이미 시작·진행 중이면 늦게 온 확인이 설치 상태를 덮지 않는다.
    public static func shouldApplyCheckResult(phase: UpdatePhaseKind, hasActiveInstaller: Bool) -> Bool {
        !isInstalling(phase: phase, hasActiveInstaller: hasActiveInstaller)
    }

    /// 자동 확인 다음 예약까지의 대기 초(A2-05).
    /// 되돌림·되돌리기 실패·설치 실패 상태에서는 바로 조회해 안내를 덮지 않도록 한 주기 뒤로 미룬다.
    public static func automaticCheckDelay(lastChecked: Date?, now: Date, phase: UpdatePhaseKind) -> TimeInterval {
        switch phase {
        case .rolledBack, .rollbackFailed, .installFailed:
            return UpdateCheck.interval
        default:
            return UpdateCheck.nextCheckDelay(lastChecked: lastChecked, now: now)
        }
    }

    /// 도착한 확인 응답으로 중요 업데이트 창 값을 넣을지(A2-08).
    /// 자동 확인이 켜진 상태에서 같은 세대에 시작된 자동 요청만 창을 연다.
    public static func shouldPublishImportantOffer(
        automatic: Bool, autoCheckEnabled: Bool,
        startedGeneration: UInt64, currentGeneration: UInt64
    ) -> Bool {
        automatic && autoCheckEnabled && startedGeneration == currentGeneration
    }
}
