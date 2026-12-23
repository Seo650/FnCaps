import Foundation
import Testing
@testable import FnCapsCore

/// 도우미 표지와 실패 갈래(D-09). 다음 실행의 앱에는 표지 문자열 하나만 넘어오므로 해석은 모두 여기서 끝난다.
@Suite struct UpdateFailureTests {
    @Test func parsesEveryKnownMarker() {
        #expect(UpdateInstallMarker.parse("installed") == .installed)
        #expect(UpdateInstallMarker.parse("rolledBack") == .rolledBack)
        #expect(UpdateInstallMarker.parse("rollbackFailed") == .rollbackFailed)
        #expect(UpdateInstallMarker.parse("checkFailed") == .checkFailed)
        #expect(UpdateInstallMarker.parse("other") == .other)
    }

    @Test func unknownMarkersBecomeOther() {
        #expect(UpdateInstallMarker.parse("") == .other)
        #expect(UpdateInstallMarker.parse("RolledBack") == .other)
        #expect(UpdateInstallMarker.parse("x") == .other)
        #expect(UpdateInstallMarker.parse("rollbackFailed ") == .other)
    }

    @Test func mapsMarkersToFailureKinds() {
        #expect(UpdateInstallMarker.rolledBack.failureKind == .replaceFailed)
        #expect(UpdateInstallMarker.checkFailed.failureKind == .replaceFailed)
        #expect(UpdateInstallMarker.rollbackFailed.failureKind == .rollbackFailed)
        #expect(UpdateInstallMarker.installed.failureKind == nil)
        #expect(UpdateInstallMarker.other.failureKind == nil)
    }

    /// D-09 회귀 시험. 예전에는 두 값을 하나로 접어 되돌리기 실패를 되돌림으로 보였다.
    @Test func rollbackFailedIsNotRolledBack() {
        #expect(UpdateInstallMarker.rollbackFailed.failureKind != UpdateInstallMarker.rolledBack.failureKind)
    }

    // MARK: 설치 실패 범주 (D-09)

    @Test func mapsInstallerFailuresToKinds() {
        #expect(UpdateFailureMap.kind(failureRaw: "notInstallable") == .notInstallable)
        #expect(UpdateFailureMap.kind(failureRaw: "unsignedBuild") == .unsignedBuild)
        #expect(UpdateFailureMap.kind(failureRaw: "noAssets") == .network)
        #expect(UpdateFailureMap.kind(failureRaw: "download") == .network)
        #expect(UpdateFailureMap.kind(failureRaw: "checksum") == .rejected)
        #expect(UpdateFailureMap.kind(failureRaw: "archive") == .rejected)
        #expect(UpdateFailureMap.kind(failureRaw: "signature") == .rejected)
        #expect(UpdateFailureMap.kind(failureRaw: "version") == .rejected)
        #expect(UpdateFailureMap.kind(failureRaw: "helper") == .replaceFailed)
        #expect(UpdateFailureMap.kind(failureRaw: "") == nil)
        #expect(UpdateFailureMap.kind(failureRaw: "x") == nil)
    }

    /// `UpdateInstaller.Failure`의 rawValue 아홉 개. 앱 타깃 타입이라 Core 시험에서는 문자열로 적는다.
    /// 목록이 늘면 여기와 `UpdateFailureMap`을 함께 본다.
    @Test func everyInstallerFailureIsCategorized() {
        let all = ["notInstallable", "unsignedBuild", "noAssets", "download",
                   "checksum", "archive", "signature", "version", "helper"]
        for raw in all {
            #expect(UpdateFailureMap.kind(failureRaw: raw) != nil, "범주 없음: \(raw)")
        }
    }
}
