import SwiftUI

/// 처음 설정 2단계 · macOS 27.3 이상 권한 안내 그림(스케치 001 B1, 09-UAT Gap 1, T-09-41).
/// 2026-12-20 사용자 조정 2차(「실제 컨트롤 + 잘라 낸 화면」): 창 전체를 줄여 넣지 않고,
/// 시스템 설정에서 누를 곳 둘레만 실제 크기(행 글자 13pt)로 잘라 보인다.
/// 1) 「시스템 및 앱 보호 기능 오버라이드」 목록 아래 + 를 누르고 「최근 요청」에서 FnCaps를 고른다,
/// 2) 「‘FnCaps.app’ 앱이 제어할 앱 선택」 시트에서 왼쪽 「시스템 보호 기능 오버라이드」를 고른다,
/// 3) 펼쳐진 시트에서 항목마다 「확인」을 누르고 아래 허용 버튼을 누른다.
/// 이름은 macOS 27.3 SecurityPrivacyExtension의 언어별 원문을 그대로 쓴다(2026-12-23).
/// 버튼은 시스템 버튼(`.bordered`·`.borderedProminent`)을 그대로 쓰고 색을 바꾸지 않는다. 누를 곳은 FnCaps 기본색
/// (라이트 검정·다크 흰색) 고리와 번호 배지로만 표시한다(조정 3차: 주황은 경고 상자, 빨강은 ! 표시, 파랑은 macOS 버튼과 겹친다).
/// 고리는 대상 모양(캡슐 버튼은 캡슐, 메뉴 항목·+ 칸은 같은 둥근 사각형)을 따라 틈 없이 두른다. 그림은 누를 수 없고(`allowsHitTesting(false)`, 초점 없음) 읽기 도구에는 컷마다 단계 문장 하나로 읽힌다.
/// 실제 시스템 설정을 흉내 내는 치수(행 높이·아이콘·모서리)는 창 틀이 정하는 값이라 배율 s()를 곱하지 않는다
/// (DS.controlHeight와 같은 이유). 글자는 DS 토큰만 쓴다(04-FONT-CONSISTENCY.md). 상태를 갖지 않는다.
struct PermissionOverrideGuideView: View {
    /// 컷 높이. 3컷 중 가장 긴 컷 3(멈춤 표지 · 잠금 행 둘 · 허용)이 줄바꿈 없이 들어가는 높이다.
    private let cutHeight: CGFloat = 184
    /// 컷 2 폭. 시트 두 버튼(ko 「시스템 보호 기능 오버라이드」 + 「앱 선택」, 작은 크기)이 모두 들어가는 폭이다.
    /// 가장 긴 de 왼쪽 버튼도 고리까지 들어간다. 긴 언어는 오른쪽 버튼이 가장자리에서 조금 잘릴 수 있다(조정 3차 사용자 결정).
    private let cut2Width: CGFloat = 254
    /// 컷 3 폭. uk [허용]·[취소]와 en·ru 잠금 행이 줄지 않는 폭이다. 컷 1은 남은 폭을 쓴다.
    private let cut3Width: CGFloat = 188

    var body: some View {
        SettingsBox {
            HStack(alignment: .top, spacing: DS.s(6)) {
                column(cut1, caption: L("permission.guide.step1.title"))
                column(cut2, caption: L("permission.guide.step2.title"))
                    .frame(width: cut2Width)
                column(cut3, caption: L("permission.guide.step3.title"))
                    .frame(width: cut3Width)
            }
            .padding(DS.s(6))
        }
        .allowsHitTesting(false)
    }

    // MARK: 틀

    /// 한 칼럼: 위 잘라 낸 화면, 아래 단계 문장 한 줄. 읽기 도구에는 단계 문장만 읽힌다.
    private func column<Cut: View>(_ cut: Cut, caption: String) -> some View {
        VStack(spacing: DS.s(7)) {
            cut
                .accessibilityHidden(true)
            Text(verbatim: caption)
                .font(DS.caption)
                .fontWeight(.medium)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.85)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
    }

    /// 잘라 낸 화면 한 장: 창 바탕 + 옅은 테두리. 내용은 가장자리에서 흐려져 화면이 이어진다는 느낌을 준다.
    /// 내용은 겹쳐 그리기(overlay)로 얹어 칸 폭에 영향을 주지 않는다. 그래서 세 칸 폭이 늘 같고,
    /// 칸보다 넓은 실제 크기 화면은 가장자리에서 잘린다.
    private func cropTile<Content: View>(fade: Edge.Set,
                                         @ViewBuilder content: () -> Content) -> some View {
        Color.clear
            .frame(maxWidth: .infinity, minHeight: cutHeight, maxHeight: cutHeight)
            .overlay(alignment: .topLeading) { content() }
            .clipped()
            .mask(GuideFade(edges: fade))
            .background(Color(nsColor: .windowBackgroundColor))
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(Color(nsColor: .separatorColor)))
    }

    // MARK: 공통 부품

    /// 칸보다 넓을 수 있는 한 줄. 폭 계산에서 빼고 왼쪽에 붙여 실제 크기로 그린다.
    /// 넘치는 부분은 잘라 낸 화면 가장자리에서 흐려지며 잘린다.
    private func overflowLine<Line: View>(height: CGFloat, fade: CGFloat,
                                          @ViewBuilder _ line: () -> Line) -> some View {
        Color.clear
            .frame(height: height)
            .overlay(alignment: .leading) { line().fixedSize() }
            .mask(GuideFade(edges: .trailing, length: fade))
    }

    /// FnCaps 앱 아이콘. 앱 번들 아이콘을 그대로 쓴다.
    private func appIcon(_ size: CGFloat) -> some View {
        Image(nsImage: NSApp.applicationIconImage)
            .resizable()
            .interpolation(.high)
            .frame(width: size, height: size)
    }

    /// 시스템 설정 묶음(둥근 회색 바탕). 실제 설정 창의 그룹 바탕과 같은 시스템 색이다.
    private var groupFill: Color { Color(nsColor: .quaternarySystemFill) }

    // MARK: 컷 1 — 목록 아래 + 를 누르고 「최근 요청」에서 FnCaps 선택

    private var cut1: some View {
        cropTile(fade: [.top, .trailing]) {
            VStack(alignment: .leading, spacing: 0) {
                overrideList
                recentMenu
                    .padding(.leading, 6)
                    .padding(.top, 3)
            }
            .frame(width: 290, alignment: .leading)
            .padding(.leading, 12)
        }
    }

    /// 목록 아랫부분: 위 행의 끝, 다른 앱 자리표시 행, + − 막대. 오른쪽과 위는 잘려 나간다.
    /// + 로 추가하기 전이라 목록에는 아직 FnCaps가 없다. 다른 앱 이름은 쓰지 않고 회색 막대로 둔다.
    private var overrideList: some View {
        VStack(alignment: .leading, spacing: 0) {
            Color.clear.frame(height: 30)
            GuideSeparator()
            HStack(spacing: 9) {
                RoundedRectangle(cornerRadius: 5, style: .continuous)
                    .fill(Color(nsColor: .tertiaryLabelColor))
                    .frame(width: 22, height: 22)
                VStack(alignment: .leading, spacing: 5) {
                    Capsule()
                        .fill(Color(nsColor: .tertiaryLabelColor))
                        .frame(width: 74, height: 8)
                        .padding(.top, 3)
                    HStack(spacing: 4) {
                        Image(systemName: "exclamationmark.circle.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(Color.white, Color(nsColor: .systemRed))
                            .font(DS.label)
                        Text(verbatim: L("permission.guide.allMac"))
                            .font(DS.label)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                            .fixedSize()
                    }
                }
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            GuideSeparator()
            HStack(spacing: 0) {
                Image(systemName: "plus")
                    .font(DS.controlFont)
                    .frame(width: 26, height: 22)
                    .overlay(GuideRing(shape: .rounded(6)))
                    .overlay(alignment: .topTrailing) { GuideBadge(number: 1).offset(x: 9, y: -9) }
                Rectangle()
                    .fill(Color(nsColor: .separatorColor))
                    .frame(width: 1, height: 14)
                    .padding(.horizontal, 3)
                Image(systemName: "minus")
                    .font(DS.controlFont)
                    .foregroundStyle(.secondary)
                    .frame(width: 26, height: 22)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 5)
            .padding(.vertical, 3)
        }
        .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(groupFill))
    }

    /// + 아래로 펼쳐지는 메뉴: 「최근 요청」 머리와 강조된 FnCaps 항목.
    private var recentMenu: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(verbatim: L("permission.guide.recent"))
                .font(DS.label)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .padding(.horizontal, 10)
                .padding(.top, 3)
            HStack(spacing: 6) {
                appIcon(16)
                Text(verbatim: "FnCaps")
                    .font(DS.controlFont)
                    .foregroundStyle(Color.white)
                    .lineLimit(1)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 5)
            .padding(.vertical, 3)
            .background(RoundedRectangle(cornerRadius: 5, style: .continuous).fill(Color.accentColor))
            .overlay(GuideRing(shape: .rounded(5)))
            .padding(.horizontal, 5)
        }
        .padding(.vertical, 5)
        .frame(width: 138, alignment: .leading)
        // 메뉴 바탕: 창 바탕 위에 시스템 채움색을 한 겹 더해 다크에서도 창보다 밝게 뜬다.
        .background {
            ZStack {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Color(nsColor: .windowBackgroundColor))
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Color(nsColor: .quaternarySystemFill))
            }
        }
        .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous)
            .strokeBorder(Color(nsColor: .separatorColor)))
        .shadow(color: Color.black.opacity(0.18), radius: 8, y: 3)
    }

    // MARK: 컷 2 — 시트에서 왼쪽 버튼 선택

    /// 시트 아랫부분. 왼쪽 버튼(고리)과 오른쪽 「앱 선택」을 나란히 보인다. 더 긴 언어는 오른쪽 버튼이 가장자리에서 흐려지며 잘린다.
    private var cut2: some View {
        cropTile(fade: []) {
            VStack(alignment: .leading, spacing: 0) {
                appIcon(52)
                    .padding(.top, 20)
                    .padding(.leading, 5)
                Text(verbatim: L("permission.guide.scope"))
                    .font(DS.controlFont)
                    .fontWeight(.semibold)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 10)
                    .padding(.leading, 5)
                    .padding(.trailing, 12)
                Spacer(minLength: 0)
                // 배지·고리가 잘리지 않게 줄 높이를 넉넉히 두고 왼쪽에 고리 폭만큼 띄운다.
                overflowLine(height: 44, fade: 10) {
                    HStack(spacing: 6) {
                        GuideButton(title: L("permission.guide.override"))
                            .overlay(GuideRing(shape: .capsule))
                            .overlay(alignment: .topLeading) { GuideBadge(number: 2).offset(x: -3, y: -14) }
                        GuideButton(title: L("permission.guide.chooseApps"))
                    }
                    .padding(.leading, 5)
                    .padding(.top, 14)
                }
                .padding(.bottom, 8)
            }
            .padding(.leading, 3)
            .frame(height: cutHeight, alignment: .topLeading)
        }
    }

    // MARK: 컷 3 — 항목마다 확인 후 허용

    private var cut3: some View {
        cropTile(fade: [.bottom]) {
            VStack(alignment: .leading, spacing: 8) {
                overflowLine(height: 24, fade: 22) {
                    HStack(spacing: 7) {
                        Image(systemName: "exclamationmark.octagon.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(Color.white, Color(nsColor: .systemRed))
                            .font(DS.statusTitle)
                        Text(verbatim: L("permission.guide.stop"))
                            .font(DS.controlFont)
                            .fontWeight(.semibold)
                            .lineLimit(1)
                    }
                }
                .padding(.top, 12)
                lockRow("permission.guide.data")
                lockRow("permission.guide.files")
                // 실제 버튼 이름은 칸보다 길어 「허용」으로 줄인다. 실제 시트처럼 왼쪽이 허용, 오른쪽이 취소다
                // (2026-12-23 사용자 확인). 전체 이름은 `permission.path.27_3` 글에 있다.
                HStack(spacing: 10) {
                    GuideButton(title: L("permission.guide.allow"), prominent: true)
                        .overlay(GuideRing(shape: .capsule))
                        .overlay(alignment: .topLeading) { GuideBadge(number: 3).offset(x: -6, y: -12) }
                    GuideButton(title: L("advanced.reset.cancel"))
                    Spacer(minLength: 0)
                }
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 8)
                .padding(.leading, 6)
            }
            .padding(.horizontal, 8)
        }
    }

    /// 펼쳐진 시트의 잠금 항목 하나: 자물쇠 · 항목 이름 · 오른쪽 [확인].
    private func lockRow(_ key: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: "lock.fill")
                .font(DS.statusTitle)
                .fontWeight(.regular)
                .foregroundStyle(.secondary)
            Text(verbatim: L(key))
                .font(DS.controlFont)
                .fontWeight(.semibold)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Spacer(minLength: 4)
            GuideButton(title: L("permission.guide.ok"))
                .overlay(GuideRing(shape: .capsule))
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 8)
        .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(groupFill))
    }
}

// MARK: - 안내 그림 공통 부품(2·3단계)

/// 그림 속 시스템 버튼. 실제 macOS 버튼(`.bordered`·`.borderedProminent`, 작은 크기)을 그대로 그리고,
/// 눌리거나 초점을 받지 않는다. 창이 뒤에 있어도 강조 버튼이 회색이 되지 않게 활성 상태로 고정한다.
struct GuideButton: View {
    let title: String
    var prominent = false

    var body: some View {
        Group {
            if prominent {
                Button(title) {}
                    .buttonStyle(.borderedProminent)
            } else {
                Button(title) {}
                    .buttonStyle(.bordered)
            }
        }
        .controlSize(.small)
        // 고리(캡슐)와 모양이 같아지게 버튼도 캡슐로 고정한다.
        .buttonBorderShape(.capsule)
        .focusable(false)
        .environment(\.controlActiveState, .key)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// 누를 곳 바깥 고리. 실제 컨트롤 색은 바꾸지 않고, 대상 모양을 따라 틈 없이 바로 붙여 두른다(2026-12-23 사용자 결정).
/// 가장자리에 바탕색 실선이 비치지 않게 2pt 선 가운데 0.5pt만 대상과 겹친다.
/// 색은 FnCaps 기본색(`Color.primary`: 라이트 검정, 다크 흰색)이다(조정 3차).
struct GuideRing: View {
    enum Shape {
        /// 캡슐 모양 시스템 버튼([확인]·[허용]·시트 버튼).
        case capsule
        /// 둥근 사각형(메뉴 항목·+ 칸). 값은 대상의 모서리 반지름이다.
        case rounded(CGFloat)
    }

    let shape: Shape
    private let gap: CGFloat = 1.5

    var body: some View {
        switch shape {
        case .capsule:
            // `.continuous` 캡슐은 macOS 27에서 양 끝에 곧은 막대가 덧그려진다(렌더 확인). `.circular`를 쓴다.
            Capsule(style: .circular)
                .inset(by: -gap)
                .strokeBorder(Color.primary, lineWidth: 2)
        case .rounded(let radius):
            RoundedRectangle(cornerRadius: radius, style: .continuous)
                .inset(by: -gap)
                .strokeBorder(Color.primary, lineWidth: 2)
        }
    }
}

/// 고리에 붙는 단계 번호 배지: 기본색 원 + 창 바탕색 숫자(라이트 검정 원·흰 숫자, 다크 흰 원·검은 숫자).
struct GuideBadge: View {
    let number: Int

    var body: some View {
        Text(verbatim: "\(number)")
            .font(DS.label)
            .fontWeight(.bold)
            .foregroundStyle(Color(nsColor: .windowBackgroundColor))
            .frame(width: 16, height: 16)
            .background(Circle().fill(Color.primary))
    }
}

/// 설정 묶음 안의 행 구분선.
struct GuideSeparator: View {
    var body: some View {
        Rectangle()
            .fill(Color(nsColor: .separatorColor))
            .frame(height: 1)
            .padding(.leading, 10)
    }
}

/// 잘라 낸 화면 가장자리 흐림. 지정한 가장자리에서 `length`(기본 22pt) 동안 내용이 사라진다.
struct GuideFade: View {
    let edges: Edge.Set
    var length: CGFloat = 22

    var body: some View {
        GeometryReader { proxy in
            let w = max(proxy.size.width, 1)
            let h = max(proxy.size.height, 1)
            Rectangle()
                .fill(LinearGradient(stops: horizontalStops(w), startPoint: .leading, endPoint: .trailing))
                .mask(Rectangle()
                    .fill(LinearGradient(stops: verticalStops(h), startPoint: .top, endPoint: .bottom)))
        }
    }

    private func horizontalStops(_ w: CGFloat) -> [Gradient.Stop] {
        let f = min(length / w, 0.4)
        return [
            .init(color: edges.contains(.leading) ? .clear : .black, location: 0),
            .init(color: .black, location: edges.contains(.leading) ? f : 0),
            .init(color: .black, location: edges.contains(.trailing) ? 1 - f : 1),
            .init(color: edges.contains(.trailing) ? .clear : .black, location: 1),
        ]
    }

    private func verticalStops(_ h: CGFloat) -> [Gradient.Stop] {
        let f = min(length / h, 0.4)
        return [
            .init(color: edges.contains(.top) ? .clear : .black, location: 0),
            .init(color: .black, location: edges.contains(.top) ? f : 0),
            .init(color: .black, location: edges.contains(.bottom) ? 1 - f : 1),
            .init(color: edges.contains(.bottom) ? .clear : .black, location: 1),
        ]
    }
}
