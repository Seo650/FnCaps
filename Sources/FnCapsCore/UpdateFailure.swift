import Foundation

/// 업데이트 설치 실패의 갈래(D-09). Core는 갈래 이름만 정하고, 어느 문구를 보일지는 앱이 고른다.
/// 다른 업데이터(Sparkle)처럼 단계별로 나누고 짧은 원인을 붙이는 방식을 따른다(RESEARCH Pattern 4).
public enum UpdateFailureKind: String, Equatable, Sendable {
    /// 설치 위치가 아니거나 쓸 수 없어 시작도 못 했다. 다시 시도해도 같다.
    case notInstallable
    /// 스스로 서명한 빌드라 교체 뒤 권한 기록(TCC)이 유지되지 않는다. 릴리스 페이지에서 받는다.
    case unsignedBuild
    /// 내려받기·자산 확인 실패. 네트워크나 GitHub 응답 문제다.
    case network
    /// 체크섬·압축·서명·버전 검사에서 거절됐다. 받은 파일이 조건을 채우지 못했다(T-05-14).
    case rejected
    /// 도우미·교체 단계에서 실패해 원래 앱으로 돌아왔다.
    case replaceFailed
    /// 되돌리기까지 실패해 설치 자리에 앱이 없다. 도우미가 복구 대화상자를 띄운다(D-08).
    case rollbackFailed
}

/// 도우미가 `update.installResult`에 남기는 표지. 다음 실행의 앱이 읽는다(T-05-14, D-09).
/// 값은 고정 문자열뿐이고, 그 밖의 값은 `other`로 읽어 상태를 바꾸지 않는다(T-05-16).
public enum UpdateInstallMarker: String, Equatable, Sendable {
    /// 새 앱이 살아 있다고 확인됐다.
    case installed
    /// 교체를 되돌려 원래 앱이 설치 자리에 있다.
    case rolledBack
    /// 되돌리지도 못했다. 표지를 읽을 앱이 없으므로 도우미가 그 자리에서 알린다(D-08).
    case rollbackFailed
    /// 교체에 닿기 전 검사에서 멈췄다(종료 코드 64~67). 화면 안내는 rolledBack과 같고 로그만 다르다.
    case checkFailed
    /// 알 수 없는 값. 상태를 바꾸지 않는다.
    case other

    /// 표지 문자열을 읽는다. 값이 없거나 알 수 없으면 `other`다.
    public static func parse(_ raw: String) -> UpdateInstallMarker {
        UpdateInstallMarker(rawValue: raw) ?? .other
    }

    /// 앱 화면에 보일 실패 갈래. 설치 성공과 알 수 없는 값은 nil이다.
    public var failureKind: UpdateFailureKind? {
        switch self {
        case .rolledBack, .checkFailed:
            return .replaceFailed
        case .rollbackFailed:
            return .rollbackFailed
        case .installed, .other:
            return nil
        }
    }
}

/// `UpdateInstaller.Failure`의 rawValue를 실패 갈래로 접는다(D-09, RESEARCH Pattern 4).
/// Installer는 앱 타깃이라 Core는 rawValue 문자열을 경계로 받는다. 알 수 없는 값은 nil이고
/// 호출하는 쪽이 일반 실패 문구로 처리한다.
public enum UpdateFailureMap {
    public static func kind(failureRaw: String) -> UpdateFailureKind? {
        switch failureRaw {
        case "notInstallable": return .notInstallable
        case "unsignedBuild": return .unsignedBuild
        case "noAssets", "download": return .network
        case "checksum", "archive", "signature", "version": return .rejected
        case "helper": return .replaceFailed
        default: return nil
        }
    }
}
