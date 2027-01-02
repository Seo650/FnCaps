#if DEBUG
import AppKit
import Combine
import FnCapsCore

/// DEBUG 전용: 가짜 중요 릴리스 확인 결과로 중요 업데이트 창만 띄운다(D-19-5).
///
/// AppModel·CapsController·키 탭·사용자 defaults를 만들지 않으므로 Caps 매핑과 #60에 닿지 않는다.
/// `UpdateController(defaults: nil, fetch:)`에 고정 응답을 넣고 자동 확인 경로를 한 번 돌린다.
/// 릴리스 빌드에는 이 파일과 시작 인수가 들어가지 않는다(T-06-13). 실제 설치 성공은 시험하지 않는다.
enum ImportantUpdateDebug {
    static let argument = "--debug-important-update"

    private static var subscriptions = Set<AnyCancellable>()
    /// app.run() 동안 창 컨트롤러를 붙잡아 둔다.
    private static var windowController: ImportantUpdateWindowController?

    static func run(_ arguments: [String]) -> Int32 {
        let app = NSApplication.shared
        // main.swift 끝과 같은 정책. 화면에 Dock 아이콘을 만들지 않는다.
        app.setActivationPolicy(.accessory)

        let launchedAt = Date()
        let delay = delayArgument(arguments)
        let autoClose = arguments.contains("--debug-auto-close")
        // 상자가 DS.s(160)을 넘어 스크롤하는지 보는 긴 글(06-02 V1).
        let releaseData = fakeReleaseData(long: arguments.contains("--debug-long-text"))

        let updates = UpdateController(defaults: nil, fetch: { _ in
            (releaseData, HTTPURLResponse(
                url: URL(string: "https://api.github.com/repos/Seo650/FnCaps/releases/latest")!,
                statusCode: 200, httpVersion: nil, headerFields: nil)!)
        })
        let controller = ImportantUpdateWindowController(updates: updates, launchedAt: launchedAt)
        windowController = controller
        controller.onClose = {
            print("important debug closed")
            exit(0)
        }

        var shown = false
        updates.$importantOffer
            .compactMap { $0 }
            .sink { _ in
                guard !shown else { return }
                shown = true
                // 창 컨트롤러도 같은 값을 받아 창을 만든다. 구독 순서에 기대지 않고 한 박자 뒤에 확인한다.
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    let activate = ImportantNotice.activatesOnShow(launchedAt: launchedAt, now: Date())
                    print("important debug shown=\(controller.isOpen) activate=\(activate)")
                    if autoClose {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { controller.close() }
                    }
                }
            }
            .store(in: &subscriptions)

        DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
            updates.debugRunAutomaticCheck()
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + delay + 15) {
            if !shown {
                print("important debug no offer")
                exit(1)
            }
        }

        app.run()
        return 0
    }

    /// `--debug-delay N`(초). 없거나 잘못되면 0.
    private static func delayArgument(_ arguments: [String]) -> TimeInterval {
        guard let i = arguments.firstIndex(of: "--debug-delay"),
              arguments.indices.contains(i + 1),
              let value = Double(arguments[i + 1]), value >= 0 else { return 0 }
        return value
    }

    /// 새 형식(명사형 줄 목록, 언어 줄은 ` • ` 구분)의 고정 릴리스 노트. below=99.0.0이라 이 빌드(0.9.x)는 항상 낮다.
    private static let fakeKoreanLine = "ko: 테스트 빌드 전환 문제 수정 • 테스트 빌드 길게 누르기 지원"

    private static let fakeBody = """
    ## Important

    - Switching fix in this test build
    - Long-press support in this test build

    <!-- fncaps:important below=99.0.0
    \(fakeKoreanLine)
    ja: テストビルドの切り替え問題修正 • テストビルドの長押し対応
    zh-Hans: 测试版本切换问题修复 • 测试版本长按支持
    zh-Hant: 測試版本切換問題修復 • 測試版本長按支援
    de: Umschaltproblem im Testbuild behoben • Gedrückthalten im Testbuild
    es: Corrección del cambio en la compilación de prueba • Pulsación larga en la compilación de prueba
    fr: Correction du changement dans la version de test • Appui long dans la version de test
    ru: Исправление переключения в тестовой сборке • Удержание в тестовой сборке
    uk: Виправлення перемикання в тестовій збірці • Утримання в тестовій збірці
    -->
    """

    private static func fakeReleaseData(long: Bool) -> Data {
        let longKorean = "ko: "
            + Array(repeating: "테스트 빌드의 전환 문제를 길게 설명하는 문장입니다.", count: 10).joined(separator: " ")
            + " • "
            + Array(repeating: "스크롤을 확인하려고 늘린 두 번째 항목입니다.", count: 10).joined(separator: " ")
        let dict: [String: Any] = [
            "tag_name": "v99.0.0",
            "html_url": "https://github.com/Seo650/FnCaps/releases/tag/v99.0.0",
            "draft": false,
            "prerelease": false,
            "assets": [Any](),
            "body": long ? fakeBody.replacingOccurrences(of: fakeKoreanLine, with: longKorean) : fakeBody,
        ]
        return (try? JSONSerialization.data(withJSONObject: dict)) ?? Data()
    }
}
#endif
