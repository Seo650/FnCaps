import AppKit
import FnCapsCore

/// 설정 창 밖의 보조 창(중요 업데이트, 처음 설정) 공용 틀(D-01, 06-02 V1).
/// 제목 글자는 숨겨 창 메뉴·접근성용으로만 두고, 빈 도구 막대로 제목 막대를 높여 창 버튼을 모서리에서
/// 안쪽으로 들인다. 크기·포커스·닫기 규칙은 각 컨트롤러가 정한다.
/// 설정 창은 이 틀을 쓰지 않는다(모양을 바꾸지 않는다).
enum AuxiliaryWindow {
    static func make(
        identifier: String,
        title: String,
        contentSize: NSSize,
        delegate: NSWindowDelegate,
        content: NSViewController
    ) -> NSWindow {
        let window = NSWindow(
            contentRect: NSRect(origin: .zero, size: contentSize),
            styleMask: [.titled, .closable, .fullSizeContentView],
            backing: .buffered, defer: true)
        window.title = title
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        // 빈 도구 막대로 제목 막대를 높여 창 버튼을 모서리에서 안쪽으로 들인다. 설정 창과 같다(06-02 V1).
        window.toolbar = NSToolbar(identifier: identifier)
        window.toolbarStyle = .unified
        window.isReleasedWhenClosed = false
        window.level = .normal
        window.collectionBehavior = [.moveToActiveSpace]
        window.standardWindowButton(.miniaturizeButton)?.isEnabled = false
        window.standardWindowButton(.zoomButton)?.isEnabled = false
        window.delegate = delegate
        window.contentViewController = content
        // sizingOptions가 비어 있으면 contentViewController를 붙이는 순간 창이 0×0으로 줄어든다.
        // 그래서 크기를 붙인 뒤에 다시 준다(SettingsWindowController 36-41행).
        window.setContentSize(contentSize)
        return window
    }

    /// 창을 맨 앞으로. force는 협조적 활성화가 무시됐을 때 쓰는 대비책이다(09-09 O12).
    static func bringToFront(_ window: NSWindow?, force: Bool = false) {
        if force {
            NSApp.activate(ignoringOtherApps: true)
        } else {
            NSApp.activate()
        }
        window?.orderFrontRegardless()
        window?.makeKeyAndOrderFront(nil)
    }

    /// 활성화 정책 전환이 비동기로 끝난 뒤 두 번 더 앞으로 올린다. 이미 키 창이면 건너뛴다(09-09 O12).
    static func bringToFrontWithRetries(
        _ window: @escaping () -> NSWindow?,
        onRetry: @escaping (TimeInterval) -> Void = { _ in }
    ) {
        for delay in [0.15, 0.5] {
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                guard let w = window(), w.isVisible, !w.isKeyWindow else { return }
                onRetry(delay)
                bringToFront(w, force: true)
            }
        }
    }

    /// 후보 적용 확인 시트. 두 창 컨트롤러가 같은 시트를 쓴다(09-09 O12).
    static func candidateAlert(preview: CandidatePreview?) -> NSAlert {
        var lines: [String] = []
        if let preview {
            // 지워지는 것을 맨 앞에 둔다(A4-03).
            if !preview.droppedChordIDs.isEmpty {
                lines.append(LF("help.cand.confirm.droppedChords", preview.droppedChordIDs.count))
            }
            if !preview.emptyChordIDs.isEmpty { lines.append(L("help.cand.confirm.chord")) }
            if preview.unusedCount >= 1 { lines.append(LF("help.cand.confirm.unused", preview.unusedCount)) }
        }
        let alert = NSAlert()
        alert.alertStyle = .informational
        alert.messageText = L("help.cand.confirm.title")
        alert.informativeText = lines.joined(separator: "\n")
        alert.addButton(withTitle: L("help.cand.confirm.apply"))
        let cancel = alert.addButton(withTitle: L("help.cand.confirm.cancel"))
        cancel.keyEquivalent = "\u{1b}"
        return alert
    }
}
