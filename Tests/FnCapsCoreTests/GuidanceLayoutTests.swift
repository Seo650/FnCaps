import Foundation
import Testing
@testable import FnCapsCore

// D-21~D-28, 04.4 D-01~D-06: 언어 수, 중심 언어(D-27), 후보 목록(D-02·D-04·D-05),
// 지금 배치(D-12 「사용 중」) 계산 시험.
// 숫자는 PressReach(=ListSwitcher BFS) 계산값이므로 손으로 쓴 값이 아니다.

private enum GFx {
    static let en = makeSource("com.apple.keylayout.ABC", ["en"])
    static let ko2 = makeSource("com.apple.inputmethod.Korean.2SetKorean", ["ko"])
    static let ko3 = makeSource("org.youknowone.inputmethod.Gureum.han2", ["ko"])
    static let ja = makeSource("com.apple.inputmethod.Kotoeri.RomajiTyping.Japanese", ["ja"])
    static let zh = makeSource("com.apple.inputmethod.SCIM.ITABC", ["zh-Hans"])
    static let ru = makeSource("com.apple.keylayout.Russian", ["ru"])

    static func input(
        sources: [SourceInfo], caps: [String], fn: [String], assigned: [String] = [],
        entry: EntryChoices = EntryChoices(), system: String? = nil
    ) -> GuidanceInput {
        GuidanceInput(sources: sources, caps: caps, fn: fn, assigned: assigned,
                      entry: entry, systemLanguage: system)
    }

    /// 켜짐·선택 가능 여부를 정하는 시험용 소스(D-48).
    static func source(
        _ id: String, _ languages: [String], enabled: Bool = true, selectable: Bool = true
    ) -> SourceInfo {
        SourceInfo(
            id: id, localizedName: id, languages: languages, type: "TISTypeKeyboardLayout",
            bundleID: nil, inputModeID: nil, isSelectCapable: selectable, isEnabled: enabled)
    }
}

@Suite struct GuidanceLayoutTests {
    private static func ready(_ input: GuidanceInput) -> GuidanceLayout.Ready? {
        if case .ready(let ready) = GuidanceLayout.make(input) { return ready }
        return nil
    }

    @Test func singleWhenFewerThanTwoLanguages() {
        #expect(GuidanceLayout.make(GFx.input(sources: [GFx.en], caps: [GFx.en.id], fn: [])) == .single)
        #expect(GuidanceLayout.make(GFx.input(sources: [GFx.ko2], caps: [], fn: [GFx.ko2.id])) == .single)
    }

    @Test func sameLanguageSourcesCountOnce() throws {
        let r = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ko3], caps: [GFx.en.id], fn: [GFx.ko2.id])))
        #expect(r.languageCount == 2)
        #expect(r.english == GFx.en.id)
    }

    @Test func centerFollowsSystemLanguage() throws {
        let sources = [GFx.en, GFx.ko2, GFx.ja]
        let jaSystem = try #require(Self.ready(GFx.input(
            sources: sources, caps: [GFx.en.id], fn: [GFx.ko2.id, GFx.ja.id], system: "ja-JP")))
        #expect(jaSystem.center == GFx.ja.id)

        let enSystem = try #require(Self.ready(GFx.input(
            sources: sources, caps: [GFx.en.id], fn: [GFx.ko2.id, GFx.ja.id], system: "en-US")))
        #expect(enSystem.center == GFx.ko2.id)

        let noFn = try #require(Self.ready(GFx.input(
            sources: sources, caps: [GFx.en.id], fn: [], system: "en-US")))
        #expect(noFn.center == GFx.ko2.id)
    }

    @Test func candidatesForTwoAndThreeLanguages() throws {
        let two = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2], caps: [GFx.en.id], fn: [GFx.ko2.id])))
        #expect(two.candidates.count == 2)
        #expect(two.candidates[0].caps == [GFx.ko2.id, GFx.en.id])
        #expect(two.candidates[0].fn.isEmpty)
        #expect(two.candidates[0].maxPresses == 1)

        // 3개 언어(UAT U-4): ① Caps [영어] + fn [중심, 일] 다음 언어 ② 중심 언어 복제.
        let three = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id], system: "en-US")))
        #expect(three.candidates.count == 2)
        #expect(three.candidates[0].caps == [GFx.en.id])
        #expect(three.candidates[0].fn == [GFx.ko2.id, GFx.ja.id])
        #expect(three.candidates[0].assigned.isEmpty)
        #expect(three.candidates[0].maxPresses == 1)
        #expect(three.candidates[1].caps == [GFx.ko2.id, GFx.en.id])
        #expect(three.candidates[1].fn == [GFx.ko2.id, GFx.ja.id])
        #expect(three.candidates[1].assigned.isEmpty)
        #expect(three.candidates[1].maxPresses == 2)

        // 사용자의 진입 언어 선택은 후보 목록을 바꾸지 않는다(D-14).
        let threeLast = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id], entry: .both(.last), system: "en-US")))
        #expect(threeLast.candidates == three.candidates)
    }

    @Test func candidatesForFourAndFiveLanguages() throws {
        let four = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja, GFx.zh], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id, GFx.zh.id], system: "en-US")))
        #expect(four.candidates.count == 3)
        #expect(four.candidates[0].caps == [GFx.ko2.id, GFx.en.id])
        #expect(four.candidates[0].fn == [GFx.ja.id, GFx.zh.id])
        #expect(four.candidates[0].assigned.isEmpty)
        #expect(four.candidates[0].maxPresses == 2)
        #expect(four.candidates[1].caps == [GFx.en.id])
        #expect(four.candidates[1].fn == [GFx.ko2.id, GFx.ja.id])
        #expect(four.candidates[1].assigned == [GFx.zh.id])
        #expect(four.candidates[1].maxPresses == 2)
        #expect(four.candidates[2].caps == [GFx.en.id])
        #expect(four.candidates[2].fn == [GFx.ko2.id])
        #expect(four.candidates[2].assigned == [GFx.ja.id, GFx.zh.id])
        #expect(four.candidates[2].maxPresses == 1)

        let five = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja, GFx.zh, GFx.ru], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id, GFx.zh.id, GFx.ru.id], system: "en-US")))
        #expect(five.candidates.count == 3)
        #expect(five.candidates[0].caps == [GFx.ko2.id, GFx.en.id])
        #expect(five.candidates[0].fn == [GFx.ja.id, GFx.zh.id])
        #expect(five.candidates[0].assigned == [GFx.ru.id])
        #expect(five.candidates[1].caps == [GFx.en.id])
        #expect(five.candidates[1].fn == [GFx.ko2.id, GFx.ja.id])
        #expect(five.candidates[1].assigned == [GFx.zh.id, GFx.ru.id])
        #expect(five.candidates[2].caps == [GFx.en.id])
        #expect(five.candidates[2].fn == [GFx.ko2.id])
        #expect(five.candidates[2].assigned == [GFx.ja.id, GFx.zh.id, GFx.ru.id])
        #expect(five.candidates[2].maxPresses == 1)
    }

    @Test func inUseFollowsUserLists() throws {
        let sources = [GFx.en, GFx.ko2, GFx.ja, GFx.zh]
        let loose = try #require(Self.ready(GFx.input(
            sources: sources, caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id, GFx.zh.id], system: "en-US")))
        #expect(loose.inUse == [false, false, false])

        let exact = try #require(Self.ready(GFx.input(
            sources: sources, caps: [GFx.en.id], fn: [GFx.ko2.id],
            assigned: [GFx.ja.id, GFx.zh.id], system: "en-US")))
        #expect(exact.inUse == [false, false, true])

        // 지정 목록 순서가 달라도 같은 후보다(UAT B1).
        let reordered = try #require(Self.ready(GFx.input(
            sources: sources, caps: [GFx.en.id], fn: [GFx.ko2.id],
            assigned: [GFx.zh.id, GFx.ja.id], system: "en-US")))
        #expect(reordered.inUse == [false, false, true])
    }

    @Test func noEnglishUsesCenterInCapsSlot() throws {
        let r = try #require(Self.ready(GFx.input(
            sources: [GFx.ko2, GFx.ja], caps: [GFx.ko2.id], fn: [GFx.ko2.id, GFx.ja.id],
            system: "ko-KR")))
        #expect(r.languageCount == 2)
        #expect(r.english == nil)
        #expect(r.center == GFx.ko2.id)
        #expect(r.candidates.count == 1)
        #expect(r.candidates[0].caps == [GFx.ko2.id])
        #expect(r.candidates[0].fn == [GFx.ja.id])
        #expect(r.candidates[0].maxPresses == 1)
    }

    @Test func foreignOrderStartsWithCenter() throws {
        let withEnglish = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja], caps: [GFx.en.id], fn: [GFx.ko2.id, GFx.ja.id])))
        #expect(withEnglish.foreignOrder.first == withEnglish.center)

        let noEnglish = try #require(Self.ready(GFx.input(
            sources: [GFx.ko2, GFx.ja], caps: [GFx.ko2.id], fn: [GFx.ko2.id, GFx.ja.id])))
        #expect(noEnglish.english == nil)
    }

    // MARK: - D-48

    @Test func macOSGlobeListsEnabledSources() throws {
        let disabledKo = GFx.source("org.example.disabled.ko", ["ko"], enabled: false)
        let notSelectableKo = GFx.source("org.example.hidden.ko", ["ko"], selectable: false)
        let r = try #require(Self.ready(GFx.input(
            sources: [GFx.en, disabledKo, GFx.ko2, notSelectableKo, GFx.ja],
            caps: [GFx.en.id], fn: [GFx.ko2.id, GFx.ja.id], system: "ko-KR")))
        #expect(r.macOSGlobe == [GFx.en.id, GFx.ko2.id, GFx.ja.id])
        #expect(r.languageCount == 3)

        let many = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja, GFx.zh, GFx.ru,
                      GFx.source("org.example.x1", ["x-1"]), GFx.source("org.example.x2", ["x-2"])],
            caps: [GFx.en.id], fn: [GFx.ko2.id], system: "ko-KR")))
        #expect(many.macOSGlobe == [GFx.en.id, GFx.ko2.id, GFx.ja.id, GFx.zh.id, GFx.ru.id,
                                    "org.example.x1"])
    }

    // MARK: - D-14

    /// A2: 후보는 사용자의 특정 언어 진입을 쓰지 않는다(생성기가 D-06 진입을 스스로 넣는다).
    @Test func specificEntryDoesNotChangeCandidates() throws {
        let plain = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja, GFx.zh], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id, GFx.zh.id], system: "ko-KR")))
        let specific = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja, GFx.zh], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id, GFx.zh.id],
            entry: EntryChoices(caps: .source(GFx.en.id), fn: .source(GFx.ko2.id)),
            system: "ko-KR")))

        #expect(specific.candidates == plain.candidates)
        #expect(specific.inUse == plain.inUse)
    }

    /// 04.3 WR-01(wave 2 검토): 3개 언어에서도 후보 목록은 사용자 진입과 상관없이 같다.
    @Test func specificEntryDoesNotChangeThreeLanguageCandidates() throws {
        let plain = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id], system: "ko-KR")))
        let specific = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id],
            entry: EntryChoices(caps: .source(GFx.en.id), fn: .source(GFx.ko2.id)),
            system: "ko-KR")))

        #expect(plain.candidates[0].fn == [GFx.ko2.id, GFx.ja.id])
        #expect(plain.candidates[0].assigned.isEmpty)
        #expect(specific.candidates == plain.candidates)
        // 권장 1의 fn 진입이 「다음 언어」라 진입이 같은 쪽만 「사용 중」이다(UAT U-4).
        #expect(plain.inUse[0] == true)
        #expect(specific.inUse[0] == false)
    }

    // MARK: - UAT U-4: n개 국어별 표

    @Test func tableForTwoLanguages() throws {
        let r = try #require(Self.ready(GFx.input(
            sources: [GFx.en, GFx.ko2], caps: [GFx.en.id], fn: [GFx.ko2.id])))
        #expect(r.candidates.map(\.kind) == [.capsOnly, .macOSCaps])
        #expect(r.candidates[0].caps == [GFx.ko2.id, GFx.en.id])
        #expect(r.candidates[0].fn.isEmpty)
        #expect(r.candidates[0].maxPresses == 1)
        #expect(r.candidates[1].caps == [GFx.en.id])
        #expect(r.candidates[1].fn == [GFx.ko2.id])
    }

    /// 3개 국어: ① macOS Caps + fn 2칸 다음 언어(모두 1번) ② 중심 언어 복제(옛 D-52).
    /// 복제 배치의 Caps는 직전 언어와 상관없이 늘 중심 언어로 간다.
    @Test func tableForThreeLanguagesWithDuplicate() throws {
        let input = GFx.input(
            sources: [GFx.en, GFx.ko2, GFx.ja], caps: [GFx.en.id],
            fn: [GFx.ko2.id, GFx.ja.id], system: "ko-KR")
        let r = try #require(Self.ready(input))
        #expect(r.candidates.map(\.kind) == [.macOSCaps, .duplicate])
        #expect(r.candidates[0].fn == [GFx.ko2.id, GFx.ja.id])
        #expect(r.candidates[0].entry.fn == .next)
        #expect(r.candidates[0].maxPresses == 1)
        #expect(r.candidates[0].onePressPercent == 100)

        let dup = r.candidates[1]
        #expect(dup.caps == [GFx.ko2.id, GFx.en.id])
        #expect(dup.fn == [GFx.ko2.id, GFx.ja.id])
        let dupLayout = KeyLayout(
            caps: dup.caps, fn: dup.fn, assigned: dup.assigned,
            sources: input.sources, entry: dup.entry)
        for previous in r.foreignOrder {
            var tracker = ListTracker()
            tracker.setForTesting(current: GFx.en.id, previous: previous,
                                  lastCaps: GFx.en.id, lastFn: previous)
            #expect(ListSwitcher.decide(.caps, current: GFx.en.id, layout: dupLayout,
                                        tracker: tracker) == .switchTo(r.center))
        }
    }

    // MARK: - A3-06: 한 키 상한과 적용 결과 일치

    /// 서로 다른 언어 `count`개. 영어를 넣으면 첫 소스가 영어다. 중심 언어는 늘 한국어다.
    private static func manySources(_ count: Int, english: Bool) -> [SourceInfo] {
        let foreign = ["ko", "ja", "zh-Hans", "zh-Hant", "ru", "uk", "vi", "th", "ar", "he",
                       "hi", "el", "tr", "pl", "cs", "hu", "bg", "ka", "hy", "sr"]
        let codes = (english ? ["en"] : []) + foreign
        return codes.prefix(count).map { makeSource("org.example." + $0, [$0]) }
    }

    /// 카드의 배치·숫자가 상한을 지키고, 적용한 결과와 그 뒤의 「사용 중」이 카드와 같은지 본다.
    /// 적용한 뒤의 배치 안내를 후보마다 돌려준다.
    private static func checkApply(
        _ count: Int, english: Bool, omitted: Int
    ) throws -> [(plan: GuidancePlan, lists: KeyLists, after: GuidanceLayout.Ready)] {
        let note: Comment = "\(count) languages, english \(english)"
        let sources = manySources(count, english: english)
        let ids = sources.map(\.id)
        let live = Set(ids)
        let base = KeyLists(caps: [ids[0]], fn: [], excluded: Array(ids.dropFirst()))
        let before = try #require(ready(GFx.input(
            sources: sources, caps: base.caps, fn: base.fn, system: "ko-KR")), note)
        #expect(before.languageCount == count, note)
        #expect(!before.candidates.isEmpty, note)

        return try before.candidates.enumerated().map { index, plan in
            #expect(plan.caps.count <= KeyLists.maxPerKey, note)
            #expect(plan.fn.count <= KeyLists.maxPerKey, note)
            #expect(plan.assigned.count <= KeyLists.maxPerKey, note)
            #expect(plan.omittedCount == omitted, note)
            #expect(Set(plan.caps + plan.fn + plan.assigned).count == count - omitted, note)

            let measured = PressReach.measure(KeyLayout(
                caps: plan.caps, fn: plan.fn, assigned: plan.assigned,
                sources: sources, entry: plan.entry))
            #expect(plan.maxPresses == measured?.maxPresses, note)
            #expect(plan.onePressPercent == measured?.onePressPercent, note)
            #expect(measured?.unreachable == 0, note)

            let lists = base.applying(plan, live: live)
            #expect(lists.caps == plan.caps, note)
            #expect(lists.fn == plan.fn, note)
            #expect(lists.assigned == plan.assigned, note)
            #expect(lists.entry == plan.entry, note)
            #expect(lists.excluded.count == omitted, note)

            let after = try #require(ready(GFx.input(
                sources: sources, caps: lists.caps, fn: lists.fn, assigned: lists.assigned,
                entry: lists.entry, system: "ko-KR")), note)
            #expect(after.candidates.indices.contains(index) && after.inUse[index], note)
            return (plan, lists, after)
        }
    }

    /// 세 목록에 다 들어가는 18개까지는 카드가 켜 둔 언어를 모두 담고, 적용 결과가 카드와 같다.
    /// 11개부터는 세 목록에 고르게 나눈 후보 하나이고 지정 단축키는 6개를 넘지 않는다.
    /// (15~17개는 14개·18개와 같은 갈래라 시험 시간을 줄이려고 뺐다.)
    @Test func cardsMatchAppliedListsUpToEighteenLanguages() throws {
        let balancedMax = [11: 3, 12: 3, 13: 4, 14: 4, 18: 6]
        for count in Array(2...14) + [18] {
            for english in [true, false] {
                let checked = try Self.checkApply(count, english: english, omitted: 0)
                guard let maxPresses = balancedMax[count] else { continue }
                #expect(checked.count == 1)
                let plan = try #require(checked.first).plan
                #expect(plan.assigned.count == KeyLists.maxPerKey)
                #expect(plan.maxPresses == maxPresses, "\(count) languages")
                #expect(plan.onePressPercent > 0)
                #expect(plan.entry == EntryChoices())
            }
        }
    }

    /// 18개를 넘으면 앞의 18개만 담고, 나머지는 「사용 안 함」으로 가며 카드가 그 수를 안다.
    @Test func overEighteenLanguagesReportsOmitted() throws {
        for count in 19...20 {
            for english in [true, false] {
                let checked = try Self.checkApply(count, english: english, omitted: count - 18)
                #expect(checked.count == 1)
                let first = try #require(checked.first)
                #expect(first.after.inUse == [true])
                let tail = Self.manySources(count, english: english).map(\.id).suffix(count - 18)
                #expect(Set(first.lists.excluded) == Set(tail))
            }
        }
    }

    /// 사용자의 진입 언어 선택은 폴백 후보도 바꾸지 않는다(D-14).
    @Test func userEntryDoesNotChangeBalancedCandidate() throws {
        let sources = Self.manySources(14, english: true)
        let caps = [sources[0].id]
        let plain = try #require(Self.ready(GFx.input(
            sources: sources, caps: caps, fn: [], system: "ko-KR")))
        let last = try #require(Self.ready(GFx.input(
            sources: sources, caps: caps, fn: [], entry: .both(.last), system: "ko-KR")))
        #expect(plain.candidates == last.candidates)
    }

    @Test func noEnglishStillHasCandidatesAndSingleStaysSingle() throws {
        let noEnglish = try #require(Self.ready(GFx.input(
            sources: [GFx.ko2, GFx.ja], caps: [GFx.ko2.id], fn: [GFx.ko2.id, GFx.ja.id])))
        #expect(!noEnglish.candidates.isEmpty)
        #expect(GuidanceLayout.make(GFx.input(
            sources: [GFx.en], caps: [GFx.en.id], fn: [])) == .single)
    }
}
