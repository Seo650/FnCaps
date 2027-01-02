import AppKit
import Combine
import FnCapsCore
import SwiftUI

/// 중요 업데이트 완료 팝업 창(시안 A 확정). 창은 하나뿐이고, 닫으면 다시 띄우지 않는다.
/// 언제 뜨는지는 `ImportantUpdateCompletion.consumeIfEligible`이 정한다(1회만 참).
///
/// `ImportantUpdateWindowController`와 같은 `AuxiliaryWindow` 틀을 쓰되, 이 창은 앱 시작 직후의
/// 실행에서만 뜨므로 협조적 활성화로 바로 앞에 놓고 키 창으로 연다. 높이는 내용에 맞춘다.
final class UpdateCompletionWindowController: NSObject, NSWindowDelegate {
    private let state = UpdateCompletionUIState()
    private var window: NSWindow?
    private var host: NSHostingController<UpdateCompletionView>?
    private var failureObserver: AnyCancellable?

    /// 창이 지금 보이는지.
    var isOpen: Bool { window?.isVisible ?? false }

    /// 창이 닫힐 때 부른다. DEBUG 미리보기가 종료를 알리는 데 쓴다.
    var onClose: (() -> Void)?

    /// 「완료」·닫기 버튼·Esc가 모두 이 길로 온다.
    func close() {
        window?.performClose(nil)
    }

    /// 완료 팝업을 띄운다. 이미 열려 있으면 내용만 바꿔 다시 배치한다.
    func show(version: String) {
        state.linkOpenFailed = false
        if let window, let host {
            host.rootView = makeView(version: version)
            layout(window: window, host: host, recenter: true)
            present(window)
            return
        }
        let host = NSHostingController(rootView: makeView(version: version))
        host.sizingOptions = []
        let window = AuxiliaryWindow.make(
            identifier: "updateCompletion", title: L("update.complete.title"),
            contentSize: NSSize(width: DS.s(420), height: DS.s(280)), delegate: self, content: host)
        self.window = window
        self.host = host
        layout(window: window, host: host, recenter: true)
        // 브라우저 열기 실패 한 줄이 나타나면 창을 그만큼 늘린다. 그대로 두면 「완료」 버튼이 아래로 잘린다.
        // @Published는 값이 바뀌기 전에 알리므로 다음 차례에 잰다.
        failureObserver = state.$linkOpenFailed
            .dropFirst()
            .removeDuplicates()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                guard let self, let window = self.window, let host = self.host else { return }
                self.layout(window: window, host: host, recenter: false)
            }
        present(window)
    }

    private func makeView(version: String) -> UpdateCompletionView {
        UpdateCompletionView(state: state, version: version) { [weak self] in self?.close() }
    }

    /// 폭 `DS.s(420)`을 고정하고 높이는 내용에 맞춘다. `sizingOptions`가 비어 있으면 `host.view`의
    /// `fittingSize`가 0에 가깝다(06-02 V1). `ImportantUpdateWindowController`처럼 `NSHostingView`로 따로 잰다.
    private func layout(window: NSWindow, host: NSHostingController<UpdateCompletionView>, recenter: Bool) {
        let width = DS.s(420)
        let probe = NSHostingView(rootView: host.rootView)
        probe.frame = NSRect(x: 0, y: 0, width: width, height: DS.s(280))
        probe.layoutSubtreeIfNeeded()
        let height = max(probe.fittingSize.height, DS.s(1))
        if recenter {
            window.setContentSize(NSSize(width: width, height: height))
            window.center()
            return
        }
        // 위쪽 가장자리를 붙잡고 아래로만 늘린다.
        let top = window.frame.maxY
        var frame = window.frameRect(forContentRect: NSRect(x: 0, y: 0, width: width, height: height))
        frame.origin = NSPoint(x: window.frame.origin.x, y: top - frame.height)
        window.setFrame(frame, display: true, animate: false)
    }

    private func present(_ window: NSWindow) {
        NSApp.activate()
        window.makeKeyAndOrderFront(nil)
        AppLog.info("update completion window shown")
    }

    // MARK: NSWindowDelegate

    func windowWillClose(_ notification: Notification) {
        failureObserver = nil
        window = nil
        host = nil
        onClose?()
        AppLog.info("update completion window closed")
    }
}

#if DEBUG
extension UpdateCompletionWindowController {
    /// UAT에서 완료 팝업만 눈으로 보기 위한 DEBUG 전용 진입점이다(0.9.6 배포 전 검증).
    /// `AppModel`·`CapsController`·사용자 defaults를 만들지 않으므로 Caps 매핑과 #60에 닿지 않는다.
    /// 릴리스 바이너리에는 이 인자 문자열과 코드가 들어가지 않는다(T-06-13, T-Q261231-nfw-04).
    static let debugArgument = "--debug-update-completion"

    /// app.run() 동안 창 컨트롤러를 붙잡아 둔다.
    private static var previewController: UpdateCompletionWindowController?

    /// `--debug-update-completion`. 창을 띄우고 닫힐 때까지 돈다.
    /// `--debug-auto-close`가 있으면 2초 뒤 닫는다.
    static func runDebugPreview(_ arguments: [String]) -> Int32 {
        let app = NSApplication.shared
        // main.swift 끝과 같은 정책. 화면에 Dock 아이콘을 만들지 않는다.
        app.setActivationPolicy(.accessory)
        let controller = UpdateCompletionWindowController()
        previewController = controller
        let autoClose = arguments.contains("--debug-auto-close")
        controller.onClose = {
            print("update completion debug closed")
            exit(0)
        }
        // app.run() 전에는 이벤트 루프가 없으므로 첫 이벤트에서 창을 연다.
        DispatchQueue.main.async {
            controller.show(version: UpdateController.currentVersion)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                print("update completion debug shown=\(controller.isOpen)")
                if autoClose {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) { controller.close() }
                }
            }
        }
        app.run()
        return 0
    }
}
#endif
