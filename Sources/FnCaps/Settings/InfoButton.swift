import SwiftUI

/// ⓘ 버튼. 올리면 말풍선, 누르면 popover(한 번에 하나만).
/// 표시 상태는 `isPresented` 하나로 모은다. 기존 `init(id:text:title:ui:)`는 `ui.infoBinding(id)`를 넘긴다.
struct InfoButton: View {
    /// 팝오버 항목 한 덩어리: 굵은 이름과 그 설명.
    struct Item {
        let name: String
        let text: String
    }

    private let title: String
    private let text: String
    /// 항목 목록 위에 두는 안내 문단(A4-01). 없으면 그리지 않는다.
    private let lead: String?
    private let items: [Item]
    private let footnote: String?
    private let isPresented: Binding<Bool>
    /// 아이콘 모양. 기본은 ⓘ이고, 겹침 경고처럼 다른 아이콘이 필요하면 부르는 쪽이 바꾼다.
    private let symbol: String
    private let iconSize: CGFloat
    private let color: AnyShapeStyle
    /// 누르는 자리 한 변.
    private let hitSize: CGFloat
    /// 왼쪽 여백. 음수면 왼쪽 빈 자리를 겹치게 한다.
    private let leadingInset: CGFloat

    /// 설명 글 하나만 보이는 기존 변형. 호출처는 그대로다.
    init(id: String, text: String, title: String, ui: SettingsUIState) {
        self.title = title
        self.text = text
        self.lead = nil
        self.items = []
        self.footnote = nil
        self.isPresented = ui.infoBinding(id)
        self.symbol = "info.circle"
        self.iconSize = DS.s(10)
        self.color = AnyShapeStyle(.secondary)
        self.hitSize = DS.s(20)
        self.leadingInset = -DS.s(5)
    }

    /// 위 안내 문단(선택)·항목 이름·설명과 아래 예시를 보이는 변형(04.4 D-22, A4-01). 표시 상태는 부르는 쪽이 갖는다.
    /// 아이콘 이름·크기·색·누르는 자리·왼쪽 여백은 기본값이 ⓘ 모양이다.
    /// 기본값: 설명 옆 ⓘ는 10(04.1 UAT S7~S9, 사용자 요청). 누르는 자리(20)는 두고 왼쪽 빈 자리만 겹치게 해
    /// 제목과 ⓘ 사이를 반으로 줄인다(04.1 UAT S11).
    init(title: String, lead: String? = nil, items: [Item], footnote: String?,
         isPresented: Binding<Bool>,
         symbol: String = "info.circle",
         iconSize: CGFloat = DS.s(10),
         color: AnyShapeStyle = AnyShapeStyle(.secondary),
         hitSize: CGFloat = DS.s(20),
         leadingInset: CGFloat = -DS.s(5)) {
        self.title = title
        self.text = ""
        self.lead = lead
        self.items = items
        self.footnote = footnote
        self.isPresented = isPresented
        self.symbol = symbol
        self.iconSize = iconSize
        self.color = color
        self.hitSize = hitSize
        self.leadingInset = leadingInset
    }

    /// 말풍선·접근성 힌트에 쓸 글. 항목은 「이름: 설명」을 줄바꿈으로 잇고, 안내 문단이 있으면 맨 앞에 둔다.
    private var hint: String {
        if items.isEmpty { return text }
        var lines = items.map { "\($0.name): \($0.text)" }
        if let lead { lines.insert(lead, at: 0) }
        if let footnote { lines.append(footnote) }
        return lines.joined(separator: "\n")
    }

    var body: some View {
        Button {
            isPresented.wrappedValue.toggle()
        } label: {
            Image(systemName: symbol)
                .font(.system(size: iconSize))
                .foregroundStyle(color)
                .frame(width: hitSize, height: hitSize)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(.leading, leadingInset)
        .help(hint)
        .popover(isPresented: isPresented) {
            popoverContent
        }
        .accessibilityLabel(LF("info.label", title))
        .accessibilityHint(hint)
    }

    /// popover는 내용의 이상적 크기로 창을 잡는다. maxWidth만 주면 한 줄 높이로 잡혀 「…」로 잘린다.
    /// 폭을 고정하고 세로는 글 길이만큼 늘린다.
    @ViewBuilder
    private var popoverContent: some View {
        if items.isEmpty {
            Text(verbatim: text)
                .font(DS.value)
                .lineSpacing(DS.s(2))
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
                .frame(width: DS.s(280), alignment: .leading)
                .padding(DS.s(16))
        } else {
            VStack(alignment: .leading, spacing: DS.s(8)) {
                if let lead {
                    Text(verbatim: lead)
                        .font(DS.value)
                        .lineSpacing(DS.s(2))
                        .fixedSize(horizontal: false, vertical: true)
                }
                ForEach(items.indices, id: \.self) { index in
                    VStack(alignment: .leading, spacing: DS.s(2)) {
                        Text(verbatim: items[index].name)
                            .font(DS.bodyEmphasis)
                        Text(verbatim: items[index].text)
                            .font(DS.value)
                            .lineSpacing(DS.s(2))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                if let footnote {
                    Text(verbatim: footnote)
                        .font(DS.caption)
                        .foregroundStyle(.secondary)
                        .lineSpacing(DS.s(2))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
            .frame(width: DS.s(280), alignment: .leading)
            .padding(DS.s(16))
        }
    }
}
