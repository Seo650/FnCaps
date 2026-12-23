import FnCapsCore
import SwiftUI

/// 처음 설정 3단계 · 🌐 키 설정 그림(2026-12-20 사용자 조정 2차: 「실제 컨트롤 + 잘라 낸 화면」).
/// 시스템 설정 > 키보드 묶음 가운데를 잘라 🌐 행(27 이상 「🌐 키를 누를 때 실행할 동작」, 그 전 「🌐 키를 누르면」)과
/// 값 「입력 소스 변경」을 보인다. 행 이름은 `GlobeRowCopy`가 버전에 맞춰 고른다.
/// 행은 실제 설정 창과 같은 시스템 `Form`(`.grouped`)과 `Picker`로 그려 글꼴·팝업 모양이 실제와 같다.
/// 실제 순서대로 이웃 행 셋(밝기 조절·백라이트·키보드 탐색)을 흐리게 두어 위치만 알린다. 누를 곳은 기본색 고리(`GuideRing`)로만 표시하고,
/// 그림은 누를 수 없으며 초점을 받지 않는다. 읽기 도구에는 안내 문장 하나로 읽힌다. 상태를 갖지 않는다.
struct GlobeSettingGuideView: View {
    /// macOS 주 버전. 행 이름과 읽기 도구 문장을 버전에 맞춘다(`GlobeRowCopy`). 렌더 하니스가 주입한다.
    var osMajor: Int = ProcessInfo.processInfo.operatingSystemVersion.majorVersion

    var body: some View {
        SettingsBox {
            cropTile
                .padding(DS.s(10))
        }
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(verbatim: L(GlobeRowCopy.helpKey(osMajor: osMajor))))
    }

    /// 잘라 낸 키보드 설정 화면. 실제 설정 창 오른쪽 칸 폭(약 470pt)으로 가운데 둔다.
    /// 높이는 네 행 묶음과 위아래 창 여백이 들어가는 값이다(실제 크기라 배율 s()를 곱하지 않는다).
    private var cropTile: some View {
        form
            .frame(height: 196)
            .frame(maxWidth: 470)
            .background(Color(nsColor: .windowBackgroundColor))
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(Color(nsColor: .separatorColor)))
            .frame(maxWidth: .infinity)
            .accessibilityHidden(true)
    }

    private var form: some View {
        Form {
            Section {
                Toggle(isOn: .constant(true)) {
                    Text(verbatim: L("setup.globe.brightness"))
                }
                .focusable(false)
                .opacity(0.35)
                Picker(selection: .constant(0)) {
                    Text(verbatim: L("setup.globe.never")).tag(0)
                } label: {
                    Text(verbatim: L("setup.globe.backlight"))
                }
                .focusable(false)
                .opacity(0.35)
                LabeledContent {
                    Picker(selection: .constant(0)) {
                        Text(verbatim: L("setup.globe.value")).tag(0)
                    } label: {
                        EmptyView()
                    }
                    .labelsHidden()
                    .fixedSize()
                    .focusable(false)
                    .overlay(GuideRing(shape: .capsule))
                } label: {
                    globeLabel(L(GlobeRowCopy.rowKey(osMajor: osMajor)))
                }
                Toggle(isOn: .constant(false)) {
                    Text(verbatim: L("setup.globe.navigation"))
                }
                .focusable(false)
                .opacity(0.35)
            }
        }
        .formStyle(.grouped)
        .scrollContentBackground(.hidden)
        .scrollDisabled(true)
        .contentMargins(.horizontal, 14, for: .scrollContent)
        .contentMargins(.vertical, 0, for: .scrollContent)
        .environment(\.controlActiveState, .key)
    }

    /// 문구 속 🌐를 SF Symbol `globe`로 바꾼다. 실제 설정 행처럼 기호를 글자와 같은 크기로 둔다
    /// (`GlobeText`는 본문용이라 기호를 0.8배로 줄인다).
    private func globeLabel(_ string: String) -> Text {
        let parts = string.components(separatedBy: "🌐")
        var text = Text(verbatim: parts[0])
        for part in parts.dropFirst() {
            text = text + Text(Image(systemName: "globe")) + Text(verbatim: part)
        }
        return text
    }
}
