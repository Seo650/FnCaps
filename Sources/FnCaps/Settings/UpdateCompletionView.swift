import AppKit
import Combine
import FnCapsCore
import SwiftUI

/// 업데이트 완료 팝업의 화면 동작 상태. 브라우저 열기 실패 한 줄만 다룬다.
/// 설정값이 아니라 화면 동작 상태라 컨트롤러가 소유하고 뷰는 읽기만 한다.
final class UpdateCompletionUIState: ObservableObject {
    @Published var linkOpenFailed = false
}

/// 중요 업데이트 창에서 시작한 업데이트를 마치고 새 버전이 처음 실행될 때 한 번 띄우는 완료 팝업(시안 A 확정).
/// `ImportantUpdateView`와 같은 가족(폭 `DS.s(420)`, `DS.statusTitle`·`DS.value`)이되 위아래를 압축한다:
/// 위 `DS.s(34)`, 아래 `DS.s(18)`, 요소 사이 `DS.s(12)`, 앱 아이콘 `DS.s(48)`, 상자 행 높이 `DS.s(42)`.
/// 감사·부탁 단락은 확정 문구(`update.complete.thanks`)를 그대로 보이고, 링크 버튼은 고정 상수만 연다
/// (T-Q261231-nfw-01). 강조 버튼은 「완료」 하나뿐이다.
struct UpdateCompletionView: View {
    @ObservedObject var state: UpdateCompletionUIState
    let version: String
    let close: () -> Void
    @Environment(\.colorScheme) private var scheme

    var body: some View {
        VStack(alignment: .leading, spacing: DS.s(12)) {
            header
            thanks
            linkBox
            buttonRow
        }
        // ImportantUpdateView와 같은 빈 도구 막대 제목 막대 틀이다. 내용을 제목 막대 밑까지 올리고
        // 위 여백을 직접 준다(06-02 V1).
        .padding(.top, DS.s(34))
        .padding(.bottom, DS.s(18))
        .padding(.horizontal, DS.pageInsetH)
        .frame(width: DS.s(420), alignment: .leading)
        .frame(maxHeight: .infinity, alignment: .top)
        .ignoresSafeArea(.container, edges: .top)
    }

    // MARK: 머리

    private var header: some View {
        HStack(alignment: .center, spacing: DS.s(12)) {
            Image(nsImage: NSApp.applicationIconImage)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: DS.s(48), height: DS.s(48))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: DS.s(3)) {
                Text(verbatim: L("update.complete.title"))
                    .font(DS.statusTitle)
                    .accessibilityAddTraits(.isHeader)
                Text(verbatim: LF("update.complete.body", version))
                    .font(DS.value)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
    }

    // MARK: 감사·부탁

    /// 상자 바로 위 한 단락. 브랜드 이름은 줄바꿈 금지 공백(U+00A0)을 넣은 문구 파일 값을 그대로 보인다.
    private var thanks: some View {
        Text(verbatim: L("update.complete.thanks"))
            .font(DS.value)
            .foregroundStyle(.primary)
            .lineSpacing(DS.s(3))
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: 링크 상자

    private var linkBox: some View {
        SettingsBox {
            HStack(spacing: DS.s(10)) {
                Image(nsImage: NSImage(named: scheme == .dark ? "github-mark-dark" : "github-mark") ?? NSImage())
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: DS.s(22), height: DS.s(20))
                    .accessibilityHidden(true)
                Text(verbatim: "GitHub")
                    .font(DS.rowTitle)
                Spacer(minLength: DS.s(8))
                Button {
                    state.linkOpenFailed = !NSWorkspace.shared.open(ExternalLinks.githubRepo)
                } label: {
                    HStack(spacing: DS.s(4)) {
                        Image(systemName: "star")
                        Text(verbatim: "Star")
                    }
                }
                .buttonStyle(PillButtonStyle())
                .accessibilityLabel(L("about.github.a11y"))
            }
            .padding(.horizontal, DS.rowInset)
            .frame(height: DS.s(42))
            SettingsDivider()
            HStack(spacing: DS.s(10)) {
                Image(nsImage: NSImage(named: scheme == .dark ? "bmc-cup-dark" : "bmc-cup") ?? NSImage())
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: DS.s(22), height: DS.s(20))
                    .accessibilityHidden(true)
                Text(verbatim: "Buy Me a Coffee")
                    .font(DS.rowTitle)
                Spacer(minLength: DS.s(8))
                Button(L("about.bmc.button")) {
                    state.linkOpenFailed = !NSWorkspace.shared.open(ExternalLinks.buyMeACoffee)
                }
                .buttonStyle(PillButtonStyle())
            }
            .padding(.horizontal, DS.rowInset)
            .frame(height: DS.s(42))
            if state.linkOpenFailed {
                Text(verbatim: L("about.support.openFailed"))
                    .font(DS.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, DS.rowInset)
                    .padding(.bottom, DS.s(10))
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    // MARK: 버튼

    private var buttonRow: some View {
        HStack(spacing: 0) {
            Spacer(minLength: 0)
            Button(L("update.complete.done")) { close() }
                .buttonStyle(ProminentButtonStyle())
                .keyboardShortcut(.defaultAction)
            // Esc로 닫는다. 보이지 않는 버튼 하나만 cancelAction에 묶는다.
            Button("") { close() }
                .keyboardShortcut(.cancelAction)
                .frame(width: 0, height: 0)
                .opacity(0)
                .accessibilityHidden(true)
        }
    }
}
