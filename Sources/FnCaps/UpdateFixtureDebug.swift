#if DEBUG
import AppKit
import Combine
import FnCapsCore
import Foundation

/// DEBUG 전용: 고정 응답 폴더로 앱 안 업데이트의 실제 경로를 공개 릴리스 없이 돌린다(STAB-04, D-10, RESEARCH Pitfall 4).
///
/// `UpdateController`에 고정 응답 `URLSession`을 넣어 확인 → 내려받기 → 체크섬 → 압축 → 버전 → 서명 요건 → 도우미까지
/// 진짜 코드를 그대로 지난다. 허용 호스트·자산 주소 규칙은 바꾸지 않는다(D-06 (2)).
/// AppModel·CapsController·키 탭을 만들지 않으므로 Caps 매핑과 #60에 닿지 않는다.
/// 릴리스 빌드에는 이 파일과 시작 인수·환경 변수 이름이 들어가지 않는다(T-06-13, T-09-22).
enum UpdateFixtureDebug {
    static let argument = "--debug-update-install"
    static let probeEnvironmentKey = "FNCAPS_DEBUG_FIXTURE_PROBE"
    /// 도우미가 시작 신호 전에 죽는 경우를 흉내 내는 환경 변수(Task 2).
    static let noStartEnvironmentKey = "FNCAPS_DEBUG_HELPER_NO_START"
    /// 도우미의 교체 단계 실패(stage, swap, rollback)와 실행 확인 실패(launch)를 흉내 내는 환경 변수(Task 3).
    static let faultEnvironmentKey = "FNCAPS_DEBUG_REPLACE_FAULT"

    private static var subscriptions = Set<AnyCancellable>()

    /// `--debug-update-install <고정 응답 폴더>`. 결과를 표준 출력에 줄 단위로 찍는다.
    /// 프로세스 안 실패는 종료 코드 1, 시간 초과는 2, 인자 오류는 64. 도우미 인계(handoff) 뒤 종료는 설치기가 한다.
    static func run(_ arguments: [String]) -> Int32 {
        let app = NSApplication.shared
        // main.swift 끝과 같은 정책. 화면에 Dock 아이콘을 만들지 않는다.
        app.setActivationPolicy(.accessory)
        guard let flag = arguments.firstIndex(of: argument), arguments.indices.contains(flag + 1) else {
            emit("fixture usage: \(argument) <folder>")
            return 64
        }
        let folder = URL(fileURLWithPath: arguments[flag + 1], isDirectory: true).standardizedFileURL
        UpdateFixtureProtocol.root = folder
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [UpdateFixtureProtocol.self]
        let session = URLSession(configuration: configuration)
        let updates = UpdateController(
            defaults: nil,
            fetch: { request in try await session.data(for: request) },
            makeSession: { session })

        var finished = false
        var sawInstallingStage = false
        updates.$phase
            .sink { phase in
                guard !finished else { return }
                switch phase {
                case .idle:
                    break
                case .checking:
                    UpdateFixtureDebug.emit("fixture phase=checking")
                case .done(.available):
                    UpdateFixtureDebug.emit("fixture phase=available")
                    // @Published 콜백은 값이 바뀌기 전(willSet)이라 다음 돌림에서 install()을 부른다.
                    DispatchQueue.main.async {
                        guard !finished else { return }
                        updates.install()
                    }
                case .downloading:
                    UpdateFixtureDebug.emit("fixture phase=downloading")
                case .verifying:
                    UpdateFixtureDebug.emit("fixture phase=verifying")
                case .installing:
                    UpdateFixtureDebug.emit("fixture phase=installing")
                    if sawInstallingStage {
                        // 단계 알림 뒤 두 번째 installing은 설치기 completion(nil)이다. 앱 종료는 설치기가 예약한다.
                        finished = true
                        UpdateFixtureDebug.emit("fixture result=handoff")
                    } else {
                        sawInstallingStage = true
                    }
                case .installFailed(let failure):
                    finished = true
                    UpdateFixtureDebug.emit("fixture result=failed kind=\(failure.rawValue)")
                    exit(1)
                case .done:
                    finished = true
                    UpdateFixtureDebug.emit("fixture result=failed kind=check")
                    exit(1)
                case .rolledBack, .rollbackFailed:
                    finished = true
                    UpdateFixtureDebug.emit("fixture result=failed kind=marker")
                    exit(1)
                }
            }
            .store(in: &subscriptions)

        DispatchQueue.main.asyncAfter(deadline: .now() + 120) {
            guard !finished else { return }
            finished = true
            UpdateFixtureDebug.emit("fixture result=timeout")
            exit(2)
        }

        updates.checkNow()
        app.run()
        return 0
    }

    /// 되돌린 뒤 다시 띄운 원래 앱이 확인 파일만 쓰고 끝나게 한다.
    /// 환경 변수 경로가 임시 폴더(링크 해석) 아래일 때만 쓰고 true를 돌려준다. false면 보통 앱 시작으로 이어진다.
    static func writeProbeIfRequested() -> Bool {
        guard let path = ProcessInfo.processInfo.environment[probeEnvironmentKey], !path.isEmpty else {
            return false
        }
        let resolved = URL(fileURLWithPath: path).resolvingSymlinksInPath().path
        let tempRoot = FileManager.default.temporaryDirectory.resolvingSymlinksInPath().path
        // Foundation 링크 해석은 /private/var를 /var로 바꾸지 않는다. 두 표기를 같게 맞춰 임시 폴더 아래인지 본다.
        func normalize(_ s: String) -> String {
            s.hasPrefix("/private/var/") ? String(s.dropFirst("/private".count)) : s
        }
        guard normalize(resolved).hasPrefix(normalize(tempRoot) + "/") else { return false }
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "0"
        let line = "relaunched pid=\(getpid()) version=\(version)\n"
        do {
            try Data(line.utf8).write(to: URL(fileURLWithPath: resolved), options: .atomic)
        } catch {
            return false
        }
        return true
    }

    /// 도우미 교체 단계의 실패 주입(Task 3). FNCAPS_DEBUG_REPLACE_FAULT 값이 stage·swap·rollback이면 FaultOps를,
    /// launch면 실행 확인을 건너뛰는 래퍼를 쓴다. 그 밖이면 원래 구현 그대로다.
    static func replacementOps(base: ReplacementFileOps) -> ReplacementFileOps {
        switch ProcessInfo.processInfo.environment[faultEnvironmentKey] ?? "" {
        case "stage", "swap", "rollback":
            return FaultOps(base: base, fault: ProcessInfo.processInfo.environment[faultEnvironmentKey] ?? "")
        default:
            return base
        }
    }

    static func wrapLaunch(_ launch: @escaping (String) -> Bool) -> (String) -> Bool {
        if ProcessInfo.processInfo.environment[faultEnvironmentKey] == "launch" {
            return { _ in false }
        }
        return launch
    }

    private static func emit(_ line: String) {
        FileHandle.standardOutput.write(Data((line + "\n").utf8))
    }
}

/// 실제 파일 연산을 감싸 교체 단계의 원하는 이동만 실패시킨다(Task 3, T-09-22).
/// `stage`: 후보 복사 실패. `swap`: stage → 설치 자리 이동 실패(복원 이동은 성공).
/// `rollback`: stage → 설치 자리와 백업 → 설치 자리 이동(재시도 포함)이 모두 실패한다.
struct FaultOps: ReplacementFileOps {
    private struct Injected: Error {}

    let base: ReplacementFileOps
    let fault: String

    func exists(_ path: String) -> Bool {
        base.exists(path)
    }

    func copy(_ from: String, to: String) throws {
        if fault == "stage" { throw Injected() }
        try base.copy(from, to: to)
    }

    func move(_ from: String, to: String) throws {
        let fromName = (from as NSString).lastPathComponent
        let toName = (to as NSString).lastPathComponent
        let toInstalled = toName == UpdateAssets.appName
        let fromStage = fromName.hasPrefix(".fncaps-update-")
        let fromBackup = fromName.hasPrefix(".fncaps-rollback-")
        switch fault {
        case "swap":
            // 앞으로 가는 stage → 설치 자리 이동만 실패시킨다. 백업 → 설치 자리 복원은 성공해야 한다.
            if toInstalled, fromStage { throw Injected() }
        case "rollback":
            // stage → 설치 자리와 백업 → 설치 자리 복원이 모두 실패한다(재시도 포함).
            if toInstalled, fromStage || fromBackup { throw Injected() }
        default:
            break
        }
        try base.move(from, to: to)
    }

    func remove(_ path: String) throws {
        try base.remove(path)
    }
}

/// 고정 응답 폴더의 파일로 GitHub API·자산 주소를 흉내 내는 URLProtocol이다.
/// 허용 주소 규칙은 그대로 두고, 응답의 HTTPURLResponse url은 요청 주소를 쓴다(RESEARCH Pitfall 4 (1)).
/// 폴더 파일: `release.json`, `<자산 이름>`, `redirect-host`, `status-<자산 이름>`, `overflow-<자산 이름>`.
final class UpdateFixtureProtocol: URLProtocol {
    static var root: URL?

    private static let apiHost = "api.github.com"
    private static let apiPath = "/repos/Seo650/FnCaps/releases/latest"
    private static let assetHost = "release-assets.githubusercontent.com"
    private static let chunkSize = 1 << 20

    private var stopRequested = false

    override class func canInit(with request: URLRequest) -> Bool {
        root != nil
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        stopRequested = false
        guard let root = Self.root, let url = request.url else {
            client?.urlProtocol(self, didFailWithError: URLError(.badURL))
            return
        }
        let host = url.host?.lowercased() ?? ""
        let segments = url.path.split(separator: "/", omittingEmptySubsequences: false).map(String.init)

        if host == Self.apiHost, url.path == Self.apiPath {
            serveRelease(root: root, url: url)
            return
        }
        // 자산 주소(https://github.com/Seo650/FnCaps/releases/download/<tag>/<name>)는 자산 호스트로 302를 낸다.
        if host == "github.com", segments.count == 7,
           segments[1].lowercased() == "seo650", segments[2].lowercased() == "fncaps",
           segments[3] == "releases", segments[4] == "download" {
            redirect(name: segments[6], root: root, url: url)
            return
        }
        // 리디렉션 뒤 자산 호스트 요청은 마지막 경로 조각 이름의 파일을 준다.
        serveAsset(name: segments.last ?? "", root: root, url: url)
    }

    override func stopLoading() {
        stopRequested = true
    }

    private func serveRelease(root: URL, url: URL) {
        guard let data = try? Data(contentsOf: root.appendingPathComponent("release.json")) else {
            reply(status: 404, body: Data(), url: url)
            return
        }
        reply(status: 200, body: data, url: url, contentType: "application/json")
    }

    private func redirect(name: String, root: URL, url: URL) {
        let targetHost: String
        if let raw = try? String(contentsOf: root.appendingPathComponent("redirect-host"), encoding: .utf8) {
            let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
            targetHost = trimmed.isEmpty ? Self.assetHost : trimmed
        } else {
            targetHost = Self.assetHost
        }
        guard let target = URL(string: "https://\(targetHost)/fixture/\(name)") else {
            client?.urlProtocol(self, didFailWithError: URLError(.badURL))
            return
        }
        let headers = ["Location": target.absoluteString]
        guard let response = HTTPURLResponse(
            url: url, statusCode: 302, httpVersion: "HTTP/1.1", headerFields: headers) else {
            client?.urlProtocol(self, didFailWithError: URLError(.badServerResponse))
            return
        }
        client?.urlProtocol(self, wasRedirectedTo: URLRequest(url: target), redirectResponse: response)
    }

    private func serveAsset(name: String, root: URL, url: URL) {
        guard !name.isEmpty, !name.contains("/"), !name.hasPrefix(".") else {
            reply(status: 404, body: Data(), url: url)
            return
        }
        if let raw = try? String(contentsOf: root.appendingPathComponent("status-\(name)"), encoding: .utf8),
           let status = Int(raw.trimmingCharacters(in: .whitespacesAndNewlines)) {
            reply(status: status, body: Data(), url: url)
            return
        }
        guard let data = try? Data(contentsOf: root.appendingPathComponent(name)) else {
            reply(status: 404, body: Data(), url: url)
            return
        }
        let overflow = (try? String(contentsOf: root.appendingPathComponent("overflow-\(name)"), encoding: .utf8))
            .flatMap { Int($0.trimmingCharacters(in: .whitespacesAndNewlines)) } ?? 0
        let extra = max(0, overflow)
        let headers = [
            "Content-Length": String(data.count + extra),
            "Content-Type": "application/octet-stream",
        ]
        guard let response = HTTPURLResponse(
            url: url, statusCode: 200, httpVersion: "HTTP/1.1", headerFields: headers) else {
            client?.urlProtocol(self, didFailWithError: URLError(.badServerResponse))
            return
        }
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        deliver(data, overflow: extra)
        if !stopRequested {
            client?.urlProtocolDidFinishLoading(self)
        }
    }

    private func deliver(_ data: Data, overflow: Int) {
        var offset = 0
        while offset < data.count && !stopRequested {
            let end = min(offset + Self.chunkSize, data.count)
            client?.urlProtocol(self, didLoad: data.subdata(in: offset..<end))
            offset = end
        }
        guard overflow > 0 else { return }
        let zeros = Data(count: Self.chunkSize)
        var remaining = overflow
        while remaining > 0 && !stopRequested {
            let count = min(Self.chunkSize, remaining)
            client?.urlProtocol(self, didLoad: count == Self.chunkSize ? zeros : zeros.prefix(count))
            remaining -= count
        }
    }

    private func reply(status: Int, body: Data, url: URL, contentType: String? = nil) {
        var headers = ["Content-Length": String(body.count)]
        if let contentType { headers["Content-Type"] = contentType }
        guard let response = HTTPURLResponse(
            url: url, statusCode: status, httpVersion: "HTTP/1.1", headerFields: headers) else {
            client?.urlProtocol(self, didFailWithError: URLError(.badServerResponse))
            return
        }
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        if !body.isEmpty, !stopRequested {
            client?.urlProtocol(self, didLoad: body)
        }
        if !stopRequested {
            client?.urlProtocolDidFinishLoading(self)
        }
    }
}
#endif
