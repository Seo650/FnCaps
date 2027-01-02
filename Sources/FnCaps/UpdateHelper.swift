import AppKit
import Foundation
import FnCapsCore

/// 앱 안 업데이트(D-08)의 도우미 모드. 새 앱으로 띄운 같은 실행 파일이 부모 종료를 기다렸다가
/// 설치본을 교체하고, 새 앱이 영수증에 자기 pid를 쓰는지로 성공을 판정한다.
/// AppDelegate·AppModel·CapsController·키 매핑을 만들지 않는다. 되돌리기 실패 때 NSAlert 하나만 띄운다(D-08).
/// 근거: RESEARCH Pitfall 5, T-05-13.
enum UpdateHelper {
    static let argument = "--install-update"

    /// 부모 종료 대기 60초, 영수증 대기 20초, 살아 있음 확인 2초(T-05-12).
    static let parentWaitLimit: TimeInterval = 60
    static let receiptLimit: TimeInterval = 20
    static let stabilityLimit: TimeInterval = 2
    private static let pollInterval: TimeInterval = 0.1

    /// 종료 코드: 0 설치, 1 되돌림, 64 인자, 65 작업 경로 거부, 66 부모 대기 초과, 67 후보 재검사 실패.
    /// 64~67처럼 교체에 닿기 전에 실패해도 결과 표지를 쓰고, 작업 폴더를 지우고, 부모가 이미 종료했으면
    /// 원래 앱을 다시 띄운다. 사용자가 메뉴 막대 앱 없이 남지 않게 한다(05 WR-02).
    static func run(_ arguments: [String]) -> Int32 {
        // 교체가 시작되면 Bundle.main이 백업 자리로 옮겨져 .lproj를 읽지 못할 수 있다.
        // 복구 대화상자 문구는 시작 시점에 미리 읽어 둔다(RESEARCH Pattern 2, Pitfall 7).
        let recovery = RecoveryText.load()
        let installed = Bundle.main.bundlePath
        guard let flag = arguments.firstIndex(of: argument),
              arguments.count == flag + 5 else {
            return abort(64, workspace: nil, parentPid: arguments.last.flatMap { Int32($0) }, installed: installed)
        }
        let version = arguments[flag + 3]
        guard let parentPid = Int32(arguments[flag + 4]) else {
            return abort(64, workspace: nil, parentPid: nil, installed: installed)
        }

        let tempRoot = FileManager.default.temporaryDirectory.resolvingSymlinksInPath().path
        let workspace = URL(fileURLWithPath: arguments[flag + 1]).resolvingSymlinksInPath().path
        let candidate = URL(fileURLWithPath: arguments[flag + 2]).resolvingSymlinksInPath().path

        // 인자는 위조될 수 있다고 본다. 임시 폴더 바로 아래의 작업 폴더와 그 안 FnCaps.app만 받는다(T-05-09).
        // 거부한 경로는 지우지 않는다.
        guard UpdateVerification.isHelperArgumentsSafe(
                  workspace: workspace, candidate: candidate, tempRoot: tempRoot) else {
            return abort(65, workspace: nil, parentPid: parentPid, installed: installed)
        }

        #if DEBUG
        // DEBUG 이음매 전용: 도우미가 시작 신호 전에 죽는 경우를 흉내 낸다(09-08 Task 2, T-09-22).
        // 표지를 쓰지 않고 끝나므로 부모가 Failure.helper로 남는다.
        if ProcessInfo.processInfo.environment[UpdateFixtureDebug.noStartEnvironmentKey] == "1" {
            return 70
        }
        #endif

        // 도우미가 살아서 시작했다는 신호. 부모는 이 파일이 3초 안에 보이지 않으면 앱을 유지한다
        // (RESEARCH Pitfall 8, STAB-04). 실패해도 흐름은 바꾸지 않는다. 부모가 시간 초과로 남는다.
        writeHelperStarted(workspace: workspace)

        guard waitForExit(parentPid: parentPid) else {
            return abort(66, workspace: workspace, parentPid: parentPid, installed: installed)
        }

        // 설치본은 도우미를 띄운 그 앱이다. 후보를 다시 검사한다(T-05-08, T-05-09, 05 WR-04).
        // 번들 ID 동일, 버전 == 안내한 버전, 설치본보다 새 버전이어야 한다(다운그레이드 거부).
        let candidateBundle = Bundle(url: URL(fileURLWithPath: candidate))
        guard UpdateVerification.installLocationOK(bundlePath: installed),
              let requirement = UpdateSignature.installedRequirement(bundleURL: Bundle.main.bundleURL),
              UpdateSignature.accepts(URL(fileURLWithPath: candidate), installed: requirement),
              UpdateVerification.acceptCandidate(
                  installedBundleID: Bundle.main.bundleIdentifier ?? "",
                  candidateBundleID: candidateBundle?.bundleIdentifier,
                  candidateVersion: candidateBundle?.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String,
                  releaseVersion: version,
                  installedVersion: Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "")
        else {
            return abort(67, workspace: workspace, parentPid: parentPid, installed: installed)
        }

        #if DEBUG
        // DEBUG 이음매 전용: 교체 단계 실패를 주입한다(09-08 Task 3, T-09-22).
        let replacementOps = UpdateFixtureDebug.replacementOps(base: LiveReplacementFileOps())
        let launchAndConfirmWrapped = UpdateFixtureDebug.wrapLaunch {
            launchAndConfirm(installed: $0, workspace: workspace)
        }
        #else
        let replacementOps: ReplacementFileOps = LiveReplacementFileOps()
        let launchAndConfirmWrapped: (String) -> Bool = {
            launchAndConfirm(installed: $0, workspace: workspace)
        }
        #endif
        let outcome = AppReplacement.replace(
            installed: installed, candidate: candidate, token: UUID().uuidString,
            ops: replacementOps,
            // 복사한 stage를 swap 직전에 다시 검증한다(TOCTOU, 05 WR-03).
            verifyStage: { stage in
                UnpackedTreeCheck.inspect(root: stage) == .ok
                    && UpdateSignature.accepts(URL(fileURLWithPath: stage), installed: requirement)
            },
            launchAndConfirm: launchAndConfirmWrapped)

        setMarker(marker(outcome))
        AppLog.info("update helper result=\(marker(outcome).rawValue)")
        switch outcome {
        case .installed:
            break
        case .rolledBack:
            relaunch(installed: installed)
        case .rollbackFailed(let backupPath):
            // 숨김 백업은 어떤 경로에서도 자동으로 지우지 않는다. 사용자의 유일한 원본일 수 있다(D-08).
            // 백업 전체 경로는 본문·로그에 넣지 않고 Finder 버튼의 인자로만 쓴다(T-09-08).
            showRecovery(recovery, backupPath: backupPath)
        }
        try? FileManager.default.removeItem(atPath: workspace)
        if case .installed = outcome { return 0 }
        return 1
    }

    /// 교체에 닿기 전의 실패. 표지를 쓰고, 안전하다고 확인된 작업 폴더만 지우고,
    /// 부모가 이미 종료했으면 원래 앱을 다시 띄운다(부모가 살아 있으면 중복 실행을 만들지 않는다).
    private static func abort(_ code: Int32, workspace: String?, parentPid: Int32?, installed: String) -> Int32 {
        // 교체에 닿기 전에 멈췄다. 앱 화면 안내는 rolledBack과 같고 로그만 checkFailed로 구분한다.
        setMarker(.checkFailed)
        AppLog.info("update helper abort code=\(code)")
        if let workspace { try? FileManager.default.removeItem(atPath: workspace) }
        if let parentPid, !isRunning(parentPid) { relaunch(installed: installed) }
        return code
    }

    /// 표지를 쓰고 곧바로 디스크에 내린다. 도우미가 바로 종료해도 값이 사라지지 않게 한다(05 IN-03).
    private static func setMarker(_ value: UpdateInstallMarker) {
        UserDefaults.standard.set(value.rawValue, forKey: UpdateResultMarker.defaultsKey)
        UserDefaults.standard.synchronize()
    }

    // MARK: 실행 확인

    /// 작업 폴더에 자기 pid를 남긴다. 부모가 이 파일로 도우미 시작을 확인한다(STAB-04).
    /// 권한은 소유자만 읽고 쓰게 둔다.
    private static func writeHelperStarted(workspace: String) {
        let path = workspace + "/" + UpdateAssets.helperStartedFileName
        FileManager.default.createFile(
            atPath: path, contents: Data(String(getpid()).utf8),
            attributes: [.posixPermissions: 0o600])
    }

    /// 새 설치본을 실행하고 영수증 pid를 기다린다. 영수증이 없거나 곧 죽으면 false(T-05-12).
    private static func launchAndConfirm(installed: String, workspace: String) -> Bool {
        let receipt = workspace + "/" + UpdateAssets.receiptFileName
        try? FileManager.default.removeItem(atPath: receipt)
        guard let executableURL = Bundle(url: URL(fileURLWithPath: installed))?.executableURL else { return false }

        let process = Process()
        process.executableURL = executableURL
        process.standardInput = FileHandle.nullDevice
        process.standardOutput = FileHandle.nullDevice
        process.standardError = FileHandle.nullDevice
        var environment = ProcessInfo.processInfo.environment
        environment[UpdateReceipt.environmentKey] = receipt
        process.environment = environment
        do { try process.run() } catch { return false }
        let child = process.processIdentifier

        let deadline = Date().addingTimeInterval(receiptLimit)
        while Date() < deadline {
            if receiptPid(at: receipt) == child {
                // 영수증만 쓰고 바로 죽는 경우를 거른다.
                let stable = Date().addingTimeInterval(stabilityLimit)
                while Date() < stable {
                    if !isRunning(child) { break }
                    Thread.sleep(forTimeInterval: pollInterval)
                }
                if isRunning(child) { return true }
                stop(process)
                return false
            }
            if !isRunning(child) { break }
            Thread.sleep(forTimeInterval: pollInterval)
        }
        stop(process)
        return false
    }

    /// 새 앱을 종료시키고 실제로 내려갈 때까지 기다린다(최대 2초, 안 죽으면 SIGKILL).
    /// 두 인스턴스가 겹쳐 Caps 매핑을 서로 지우지 않게, 되돌린 뒤 재실행은 이 뒤에만 한다(05 IN-04).
    private static func stop(_ process: Process) {
        guard process.isRunning else { return }
        process.terminate()
        let deadline = Date().addingTimeInterval(2)
        while process.isRunning, Date() < deadline {
            Thread.sleep(forTimeInterval: pollInterval)
        }
        if process.isRunning {
            kill(process.processIdentifier, SIGKILL)
            let killDeadline = Date().addingTimeInterval(1)
            while process.isRunning, Date() < killDeadline {
                Thread.sleep(forTimeInterval: pollInterval)
            }
        }
    }

    /// 되돌린 뒤에는 원래 앱을 다시 띄운다. 영수증은 기다리지 않는다.
    private static func relaunch(installed: String) {
        guard let executableURL = Bundle(url: URL(fileURLWithPath: installed))?.executableURL else { return }
        let process = Process()
        process.executableURL = executableURL
        process.standardInput = FileHandle.nullDevice
        process.standardOutput = FileHandle.nullDevice
        process.standardError = FileHandle.nullDevice
        try? process.run()
    }

    private static func waitForExit(parentPid: Int32) -> Bool {
        guard parentPid > 0 else { return false }
        let deadline = Date().addingTimeInterval(parentWaitLimit)
        while Date() < deadline {
            if !isRunning(parentPid) { return true }
            Thread.sleep(forTimeInterval: pollInterval)
        }
        return !isRunning(parentPid)
    }

    private static func isRunning(_ pid: Int32) -> Bool {
        pid > 0 && kill(pid, 0) == 0
    }

    private static func receiptPid(at path: String) -> Int32? {
        guard let text = try? String(contentsOfFile: path, encoding: .utf8) else { return nil }
        return Int32(text.trimmingCharacters(in: .whitespacesAndNewlines))
    }

    private static func marker(_ outcome: AppReplacement.Result) -> UpdateInstallMarker {
        switch outcome {
        case .installed: return .installed
        case .rolledBack: return .rolledBack
        case .rollbackFailed: return .rollbackFailed
        }
    }

    // MARK: 복구 대화상자

    /// 되돌리기까지 실패했을 때 도우미가 직접 띄우는 복구 대화상자(D-08, RESEARCH Pattern 2).
    /// 이 순간에는 새 앱도 원래 앱도 없으므로 도우미만 사용자에게 알릴 수 있다.
    /// 모달은 한 번만 띄우고, 고른 버튼을 돌려준다.
    /// B안(2026-12-20 사용자 승인, 09-UAT S2): 다시 받기를 먼저 권한다. 첫 버튼(기본, Return)이 릴리스 페이지 열기, 둘째 Finder에서 보기, 셋째 닫기다.
    static func showRecovery(_ text: RecoveryText, backupPath: String) -> RecoveryChoice {
        NSApplication.shared.setActivationPolicy(.accessory)
        NSApp.activate(ignoringOtherApps: true)
        let alert = NSAlert()
        alert.alertStyle = .critical
        alert.messageText = text.title
        alert.informativeText = text.body
        alert.addButton(withTitle: text.releasePage)
        alert.addButton(withTitle: text.reveal)
        alert.addButton(withTitle: text.close)
        let choice: RecoveryChoice
        switch alert.runModal() {
        case .alertFirstButtonReturn: choice = .releasePage
        case .alertSecondButtonReturn: choice = .reveal
        default: choice = .close
        }
        open(choice, backupPath: backupPath)
        return choice
    }

    /// 고른 버튼의 동작. 고정 경로 `/usr/bin/open`만 셸 없이 부른다.
    /// 숨김 백업 경로는 `-R` 인자로만 쓰고 본문·로그에 남기지 않는다(T-09-08).
    private static func open(_ choice: RecoveryChoice, backupPath: String) {
        let arguments: [String]
        switch choice {
        case .reveal:
            arguments = ["-R", backupPath]
        case .releasePage:
            arguments = [ExternalLinks.releasesLatest.absoluteString]
        case .close:
            return
        }
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/open")
        process.arguments = arguments
        process.standardInput = FileHandle.nullDevice
        process.standardOutput = FileHandle.nullDevice
        process.standardError = FileHandle.nullDevice
        try? process.run()
    }
}

/// 복구 대화상자 문구 다섯 개. 교체가 시작되면 `Bundle.main`이 옮겨져 `.lproj`를 읽지 못할 수 있으므로
/// 도우미 시작 시점에 `load()`로 한 번에 읽는다(RESEARCH Pitfall 7).
/// 릴리스 페이지 버튼은 대화상자 전용 키(동사형 「열기」)를 쓰고, 정보 쪽·중요 업데이트 창 버튼 문구와 나눈다(09-UAT S2 B안).
struct RecoveryText {
    let title: String
    let body: String
    let reveal: String
    let releasePage: String
    let close: String

    static func load() -> RecoveryText {
        RecoveryText(
            title: L("update.recovery.title"),
            body: L("update.recovery.body"),
            reveal: L("update.recovery.reveal"),
            releasePage: L("update.recovery.releasePage"),
            close: L("update.recovery.close"))
    }
}

/// 복구 대화상자에서 사용자가 고른 버튼.
enum RecoveryChoice: String {
    case reveal
    case releasePage
    case close
}

#if DEBUG
extension UpdateHelper {
    /// 큰 틀 확인점과 UAT에서 실제 대화상자를 보이기 위한 DEBUG 전용 진입점이다.
    /// 릴리스 바이너리에는 이 인자 문자열이 들어가지 않는다(T-06-13).
    static let debugRecoveryArgument = "--debug-recovery-dialog"

    /// `--debug-recovery-dialog <백업 경로>`. 임시 폴더 아래 경로만 받고 표지는 쓰지 않는다(T-09-31).
    /// 고른 버튼을 `recovery preview choice=<reveal|releasePage|close>`로 남긴다.
    static func runRecoveryPreview(_ arguments: [String]) -> Int32 {
        guard let i = arguments.firstIndex(of: debugRecoveryArgument),
              arguments.indices.contains(i + 1) else { return 64 }
        let tempRoot = FileManager.default.temporaryDirectory.resolvingSymlinksInPath().path
        let path = URL(fileURLWithPath: arguments[i + 1]).resolvingSymlinksInPath().path
        guard path.hasPrefix(tempRoot + "/") else { return 64 }
        let choice = showRecovery(RecoveryText.load(), backupPath: path)
        print("recovery preview choice=\(choice.rawValue)")
        return 0
    }
}
#endif

/// 새 앱이 자기 pid를 남기는 영수증. 도우미만 이 환경 변수를 자식에게 넣는다(T-05-05).
enum UpdateReceipt {
    static let environmentKey = "FNCAPS_UPDATE_READY"

    /// 시작이 끝난 뒤 한 번 부른다. 환경 변수가 없거나 경로가 안전하지 않거나 쓰기에 실패하면 거짓이다.
    /// 유효한 영수증을 실제로 쓴 실행만 참을 돌려줘 완료 팝업 1회 표시 판정에 쓴다(T-Q261231-nfw-02).
    @discardableResult
    static func writeIfRequested() -> Bool {
        guard let path = ProcessInfo.processInfo.environment[environmentKey], !path.isEmpty else { return false }
        defer { unsetenv(environmentKey) }
        let resolved = URL(fileURLWithPath: path).resolvingSymlinksInPath().path
        let tempRoot = FileManager.default.temporaryDirectory.resolvingSymlinksInPath().path
        guard UpdateVerification.isReceiptPathSafe(resolved, tempRoot: tempRoot) else { return false }
        do {
            try String(getpid()).write(toFile: resolved, atomically: true, encoding: .utf8)
            return true
        } catch {
            return false
        }
    }
}

/// 업데이트 결과 표지의 저장 키. 값은 `UpdateInstallMarker`의 rawValue다(T-05-14, D-09).
enum UpdateResultMarker {
    static let defaultsKey = "update.installResult"
}
