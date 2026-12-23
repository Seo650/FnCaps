import Foundation
import Testing
@testable import FnCapsCore

/// 실제 파일 시스템을 부르지 않는다. 경로 집합으로 파일 시스템을 흉내 내고 실패할 연산을 주입한다(D-08).
private final class FakeOps: ReplacementFileOps {
    private(set) var existing: Set<String>
    private let failOn: (op: String, from: String)?

    init(existing: Set<String>, failOn: (op: String, from: String)? = nil) {
        self.existing = existing
        self.failOn = failOn
    }

    private func shouldFail(_ op: String, _ from: String) -> Bool {
        guard let failOn else { return false }
        return failOn.op == op && failOn.from == from
    }

    func exists(_ path: String) -> Bool { existing.contains(path) }

    func copy(_ from: String, to: String) throws {
        if shouldFail("copy", from) { throw FakeError.injected }
        existing.insert(to)
    }

    func move(_ from: String, to: String) throws {
        if shouldFail("move", from) { throw FakeError.injected }
        existing.remove(from)
        existing.insert(to)
    }

    func remove(_ path: String) throws {
        if shouldFail("remove", path) { throw FakeError.injected }
        existing.remove(path)
    }
}

private enum FakeError: Error { case injected }

/// 지정한 (연산, 출발 경로) 조합을 `skip`번 성공시킨 뒤 `count`번 실패시킨다.
/// 되돌리기 재시험에서 「한 번만 실패」와 「계속 실패」를 같은 도구로 만든다.
private final class FlakyOps: ReplacementFileOps {
    private(set) var existing: Set<String>

    private struct Rule {
        let op: String
        let from: String
        var skip: Int
        var remaining: Int
    }

    private var rules: [Rule]

    init(existing: Set<String>, failures: [(op: String, from: String, skip: Int, count: Int)]) {
        self.existing = existing
        self.rules = failures.map {
            Rule(op: $0.op, from: $0.from, skip: $0.skip, remaining: $0.count)
        }
    }

    private func shouldFail(_ op: String, _ from: String) -> Bool {
        for i in rules.indices where rules[i].op == op && rules[i].from == from {
            if rules[i].skip > 0 {
                rules[i].skip -= 1
                return false
            }
            guard rules[i].remaining > 0 else { return false }
            rules[i].remaining -= 1
            return true
        }
        return false
    }

    func exists(_ path: String) -> Bool { existing.contains(path) }

    func copy(_ from: String, to: String) throws {
        if shouldFail("copy", from) { throw FakeError.injected }
        existing.insert(to)
    }

    func move(_ from: String, to: String) throws {
        if shouldFail("move", from) { throw FakeError.injected }
        existing.remove(from)
        existing.insert(to)
    }

    func remove(_ path: String) throws {
        if shouldFail("remove", path) { throw FakeError.injected }
        existing.remove(path)
    }
}

/// 교체·복원 순서의 실패 주입 시험(T-05-07). 성공 경로와 각 단계 실패를 따로 본다.
@Suite struct AppReplacementTests {
    private let installed = "/Applications/FnCaps.app"
    private let candidate = "/private/tmp/fncaps-update-X/FnCaps.app"
    private let token = "T"

    private var paths: (stage: String, backup: String, failed: String) {
        AppReplacement.paths(installed: installed, token: token)
    }

    @Test func pathsSitNextToInstalled() {
        let p = paths
        #expect(p.stage == "/Applications/.fncaps-update-T.app")
        #expect(p.backup == "/Applications/.fncaps-rollback-T.app")
        #expect(p.failed == "/Applications/.fncaps-failed-T.app")
    }

    @Test func successKeepsInstalledAndRemovesBackup() {
        let ops = FakeOps(existing: [installed, candidate])
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in true }, pause: { _ in })
        #expect(result == .installed)
        #expect(ops.exists(installed))
        #expect(!ops.exists(paths.backup))
        #expect(!ops.exists(paths.stage))
    }

    @Test func stageCopyFailureLeavesInstalledUntouched() {
        let ops = FakeOps(existing: [installed, candidate], failOn: (op: "copy", from: candidate))
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in true }, pause: { _ in })
        #expect(result == .rolledBack(step: "stage"))
        #expect(ops.exists(installed))
        #expect(!ops.exists(paths.stage))
    }

    @Test func backupMoveFailureRemovesStage() {
        let ops = FakeOps(existing: [installed, candidate], failOn: (op: "move", from: installed))
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in true }, pause: { _ in })
        #expect(result == .rolledBack(step: "backup"))
        #expect(ops.exists(installed))
        #expect(!ops.exists(paths.stage))
    }

    @Test func swapFailureRestoresBackup() {
        let ops = FakeOps(existing: [installed, candidate], failOn: (op: "move", from: paths.stage))
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in true }, pause: { _ in })
        #expect(result == .rolledBack(step: "swap"))
        #expect(ops.exists(installed))
        #expect(!ops.exists(paths.backup))
    }

    @Test func launchFailureRestoresBackupAndParksCandidate() {
        let ops = FakeOps(existing: [installed, candidate])
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in false }, pause: { _ in })
        #expect(result == .rolledBack(step: "launch"))
        #expect(ops.exists(installed))
        #expect(!ops.exists(paths.backup))
        #expect(!ops.exists(paths.failed))
    }

    @Test func launchFailureWithoutRestoreReportsBackupPath() {
        let ops = FakeOps(existing: [installed, candidate], failOn: (op: "move", from: paths.backup))
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in false }, pause: { _ in })
        #expect(result == .rollbackFailed(backupPath: paths.backup))
        #expect(ops.exists(paths.backup))
    }

    @Test func stageVerificationFailureRollsBackBeforeSwap() {
        let ops = FakeOps(existing: [installed, candidate])
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            verifyStage: { _ in false },
            launchAndConfirm: { _ in true }, pause: { _ in })
        #expect(result == .rolledBack(step: "stage"))
        #expect(ops.exists(installed))
        #expect(!ops.exists(paths.stage))
        #expect(!ops.exists(paths.backup))
    }

    @Test func swapFailureRemovesTheStage() {
        let ops = FakeOps(existing: [installed, candidate], failOn: (op: "move", from: paths.stage))
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in true }, pause: { _ in })
        #expect(result == .rolledBack(step: "swap"))
        #expect(ops.exists(installed))
        #expect(!ops.exists(paths.stage))
    }

    // MARK: 되돌리기 이동 한 번 재시도 (STAB-04, RESEARCH Open Question 5)

    @Test func swapFailureRetriesTheRestoreOnce() {
        let ops = FlakyOps(existing: [installed, candidate], failures: [
            (op: "move", from: paths.stage, skip: 0, count: 1),
            (op: "move", from: paths.backup, skip: 0, count: 1),
        ])
        var pauses: [TimeInterval] = []
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in true },
            pause: { pauses.append($0) })
        #expect(result == .rolledBack(step: "swap"))
        #expect(ops.exists(installed))
        #expect(pauses == [AppReplacement.retryDelay])
    }

    @Test func launchFailureRetriesParkingTheCandidateOnce() {
        // 설치본 → 백업(첫 move)은 성공하고, 설치본 → failed(둘째 move)만 한 번 실패한다.
        let ops = FlakyOps(existing: [installed, candidate], failures: [
            (op: "move", from: installed, skip: 1, count: 1),
        ])
        var pauses: [TimeInterval] = []
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in false },
            pause: { pauses.append($0) })
        #expect(result == .rolledBack(step: "launch"))
        #expect(ops.exists(installed))
        #expect(!ops.exists(paths.failed))
        #expect(pauses == [AppReplacement.retryDelay])
    }

    @Test func restoreThatKeepsFailingReportsRollbackFailedAfterOneRetry() {
        let ops = FlakyOps(existing: [installed, candidate], failures: [
            (op: "move", from: paths.backup, skip: 0, count: 2),
        ])
        var pauses: [TimeInterval] = []
        let result = AppReplacement.replace(
            installed: installed, candidate: candidate, token: token, ops: ops,
            launchAndConfirm: { _ in false },
            pause: { pauses.append($0) })
        #expect(result == .rollbackFailed(backupPath: paths.backup))
        #expect(ops.exists(paths.backup))
        #expect(pauses == [AppReplacement.retryDelay])
    }
}
