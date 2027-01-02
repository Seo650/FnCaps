import Foundation
import Testing
@testable import FnCapsCore

// D-24, D-23: 옛 합계 시험의 BFS를 제품 함수 PressReach로 올린 뒤의 시험.
// ListFx(E·K·J·Z)에 R(ru)·V(vi)를 더해 지정 단축키 배치까지 센다.
// 기대 값은 key-list-sim.py press_lists()로 계산한 값이다.

@Suite struct PressReachTests {
    private static let R = makeSource("R", ["ru"])
    private static let V = makeSource("V", ["vi"])
    private static let all: [SourceInfo] = ListFx.all + [R, V]

    private static func measure(
        caps: [String], fn: [String], assigned: [String] = [], rule: OutsideRule
    ) -> PressReach.Result? {
        PressReach.measure(
            KeyLayout(caps: caps, fn: fn, assigned: assigned, sources: all, rule: rule))
    }

    private static func measure(
        caps: [String], fn: [String], assigned: [String] = [], entry: EntryChoices
    ) -> PressReach.Result? {
        PressReach.measure(
            KeyLayout(caps: caps, fn: fn, assigned: assigned, sources: all, entry: entry))
    }

    private static let names = [
        "two_C2", "two_C1F1", "three_1_2", "three_2_1", "four_1_3", "four_2_2", "four_3_1",
    ]

    @Test func nextRuleTable() {
        let maxes = [1, 1, 1, 1, 2, 2, 2]
        let pcts = [100, 100, 100, 100, 67, 67, 67]
        for (i, name) in Self.names.enumerated() {
            let cfg = ListFx.config(name)
            let r = Self.measure(caps: cfg.caps, fn: cfg.fn, rule: .nextAfterLast)
            #expect(r?.maxPresses == maxes[i], "\(name) next max")
            #expect(r?.onePressPercent == pcts[i], "\(name) next pct")
            #expect(r?.unreachable == 0, "\(name) next unreachable")
        }
    }

    @Test func lastRuleTable() {
        let maxes = [1, 1, 2, 2, 3, 2, 3]
        let pcts = [100, 100, 83, 83, 56, 67, 56]
        for (i, name) in Self.names.enumerated() {
            let cfg = ListFx.config(name)
            let r = Self.measure(caps: cfg.caps, fn: cfg.fn, rule: .last)
            #expect(r?.maxPresses == maxes[i], "\(name) last max")
            #expect(r?.onePressPercent == pcts[i], "\(name) last pct")
            #expect(r?.unreachable == 0, "\(name) last unreachable")
        }
    }

    /// 지정 단축키가 나머지 언어를 모두 한 번에 덮으면 규칙과 무관하게 최대 1번이다.
    @Test func assignedAllInOnePress() {
        let next = Self.measure(caps: ["E"], fn: ["K"], assigned: ["J", "Z"], rule: .nextAfterLast)
        let last = Self.measure(caps: ["E"], fn: ["K"], assigned: ["J", "Z"], rule: .last)
        #expect(next?.maxPresses == 1)
        #expect(next?.onePressPercent == 100)
        #expect(last?.maxPresses == 1)
        #expect(last?.onePressPercent == 100)
    }

    /// 지정 단축키를 하나만 쓰면 fn 순환 몫이 남아 2번이 필요하다.
    @Test func assignedPartialReach() {
        let next = Self.measure(caps: ["E"], fn: ["K", "J"], assigned: ["Z"], rule: .nextAfterLast)
        let last = Self.measure(caps: ["E"], fn: ["K", "J"], assigned: ["Z"], rule: .last)
        #expect(next?.maxPresses == 2)
        #expect(next?.onePressPercent == 86)
        #expect(last?.maxPresses == 2)
        #expect(last?.onePressPercent == 81)
    }

    @Test func fiveLanguages() {
        let cycle = Self.measure(caps: ["E"], fn: ["K", "J", "Z", "R"], rule: .nextAfterLast)
        let cycleLast = Self.measure(caps: ["E"], fn: ["K", "J", "Z", "R"], rule: .last)
        #expect(cycle?.maxPresses == 3)
        #expect(cycleLast?.maxPresses == 4)
        let split = Self.measure(
            caps: ["E"], fn: ["K", "J"], assigned: ["Z", "R"], rule: .nextAfterLast)
        let splitLast = Self.measure(
            caps: ["E"], fn: ["K", "J"], assigned: ["Z", "R"], rule: .last)
        #expect(split?.maxPresses == 2)
        #expect(splitLast?.maxPresses == 2)
    }

    /// 04.3: caps [E,K] 진입 K + fn [J,Z] 진입 J. 이 구성에서는 진입 언어가 최대 누름 수와
    /// 1번 비율을 바꾸지 않는다(둘 다 값을 그대로 고정한다).
    /// 기대 값은 key-list-sim.py press()를 규칙 딕셔너리 {'C':'K','F':'J'}·{'C':'next','F':'next'}로
    /// 돌린 reach() 계산값이다: entry (최대 2, 67%, 불가 0), next (최대 2, 67%, 불가 0).
    @Test func entryLanguageKeepsPressReach() {
        let entry = Self.measure(caps: ["E", "K"], fn: ["J", "Z"],
                                 entry: EntryChoices(caps: .source("K"), fn: .source("J")))
        let next = Self.measure(caps: ["E", "K"], fn: ["J", "Z"],
                                entry: EntryChoices(caps: .next, fn: .next))
        #expect(entry?.maxPresses == 2)
        #expect(entry?.onePressPercent == 67)
        #expect(entry?.unreachable == 0)
        #expect(next?.maxPresses == 2)
        #expect(next?.onePressPercent == 67)
        #expect(next?.unreachable == 0)
    }

    /// 04.3 WR-01: 진입 언어가 결과를 실제로 바꾸는 구성. caps [E,K,J] 진입 K + fn [Z].
    /// key-list-sim.py reach()에 {'C':'K','F':'next'}를 넣으면 (최대 3, 63%, 불가 0),
    /// .next/.next면 (최대 2, 67%, 불가 0)이다. PressReach가 진입 값을 무시하면 실패한다.
    @Test func entryLanguageChangesPressReach() {
        let entry = Self.measure(caps: ["E", "K", "J"], fn: ["Z"],
                                 entry: EntryChoices(caps: .source("K"), fn: .next))
        let next = Self.measure(caps: ["E", "K", "J"], fn: ["Z"],
                                entry: EntryChoices(caps: .next, fn: .next))
        #expect(entry?.maxPresses == 3)
        #expect(entry?.onePressPercent == 63)
        #expect(entry?.unreachable == 0)
        #expect(next?.maxPresses == 2)
        #expect(next?.onePressPercent == 67)
        #expect(next?.unreachable == 0)
    }

    // MARK: 기준 전수 탐색과 비교(O3-01)

    /// 최적화한 결과가 기준 전수 탐색과 모두 같은지 본다.
    /// 어느 목록이든 그 키를 누르면 목록 안으로 들어가 끝까지 돌 수 있으므로 지금 규칙에서
    /// `unreachable`은 늘 0이다. 그래도 기준과 같은 값인지 함께 비교한다.
    private static func expectSame(
        caps: [String], fn: [String], assigned: [String] = [], entry: EntryChoices
    ) {
        let layout = KeyLayout(
            caps: caps, fn: fn, assigned: assigned, sources: all + [A], entry: entry)
        let expected = ReferenceReach.measure(layout)
        #expect(expected != nil)
        #expect(PressReach.measure(layout) == expected,
                "caps \(caps) fn \(fn) assigned \(assigned) \(entry.storageText)")
    }

    private static let A = makeSource("A", ["ar"])

    @Test func matchesReferenceForTables() {
        for name in Self.names {
            let cfg = ListFx.config(name)
            for entry in [EntryLanguage.next, .last] {
                Self.expectSame(caps: cfg.caps, fn: cfg.fn, entry: .both(entry))
            }
        }
    }

    /// 지정 단축키, 복제된 소스, 특정 진입 언어, 빈 목록, 한 칸 목록이 없는 배치(직전 소스를 묶는 경우).
    @Test func matchesReferenceForSpecialLayouts() {
        let next = EntryChoices()
        let last = EntryChoices.both(.last)
        let rows: [([String], [String], [String], EntryChoices)] = [
            (["E"], ["K"], ["J", "Z"], next),
            (["E"], ["K", "J"], ["Z"], last),
            (["E", "K"], ["J", "Z"], ["R", "V"], next),
            (["E"], [], ["R", "K"], next),
            ([], ["K", "J"], ["E"], last),
            ([], [], ["E", "K", "J"], next),
            (["K", "E"], ["K", "J"], [], EntryChoices(caps: .source("K"), fn: .source("K"))),
            (["E"], ["K", "J", "E"], [], next),
            (["E"], ["E"], ["E", "K"], last),
            (["E", "K"], ["K", "E"], ["E", "J"], next),
            (["E", "K", "J"], ["Z"], [], EntryChoices(caps: .source("K"), fn: .next)),
            (["E", "K", "J"], ["Z", "R"], ["V"], EntryChoices(caps: .source("J"), fn: .last)),
        ]
        for (caps, fn, assigned, entry) in rows {
            Self.expectSame(caps: caps, fn: fn, assigned: assigned, entry: entry)
        }
    }

    /// 고정 시드로 만든 임의 배치 40개(언어 2~6개, 복제·빈 목록·진입 규칙 섞음).
    @Test func matchesReferenceForRandomLayouts() {
        var rng = SplitMix64(state: 0x48_2701_02)
        let ids = ["E", "K", "J", "Z", "R", "V"]
        var checked = 0
        while checked < 40 {
            let pool = Array(ids.shuffled(using: &rng).prefix(Int.random(in: 2...6, using: &rng)))
            func pick(_ limit: Int) -> [String] {
                let count = Int.random(in: 0...min(limit, pool.count), using: &rng)
                return Array(pool.shuffled(using: &rng).prefix(count))
            }
            func entry(_ list: [String]) -> EntryLanguage {
                switch Int.random(in: 0...2, using: &rng) {
                case 0: return .next
                case 1: return .last
                default: return list.randomElement(using: &rng).map(EntryLanguage.source) ?? .next
                }
            }
            let caps = pick(3), fn = pick(4), assigned = pick(2)
            guard Set(caps + fn + assigned).count >= 2 else { continue }
            Self.expectSame(caps: caps, fn: fn, assigned: assigned,
                            entry: EntryChoices(caps: entry(caps), fn: entry(fn)))
            checked += 1
        }
    }

    /// 권장 배치가 언어 14개·18개에서 쓰는 크기(A3-06). 상태가 많아도 끝까지 잰다.
    @Test func measuresLargeBalancedLayouts() {
        let sources = (0..<18).map { makeSource("L\($0)", ["x\($0)"]) }
        let ids = sources.map(\.id)
        for (caps, fn, maxPresses) in [(4, 4, 4), (6, 6, 6)] {
            let layout = KeyLayout(
                caps: Array(ids[0..<caps]), fn: Array(ids[caps..<(caps + fn)]),
                assigned: Array(ids[(caps + fn)..<(caps + fn + 6)]),
                sources: sources, entry: EntryChoices())
            let r = PressReach.measure(layout)
            #expect(r?.maxPresses == maxPresses)
            #expect(r?.unreachable == 0)
        }
    }

    @Test func fewerThanTwoSourcesIsNil() {
        #expect(Self.measure(caps: ["E"], fn: [], rule: .nextAfterLast) == nil)
        #expect(Self.measure(caps: [], fn: [], assigned: [], rule: .nextAfterLast) == nil)
    }
}

/// 시험 전용 난수. 시드가 같으면 늘 같은 배치를 만든다.
private struct SplitMix64: RandomNumberGenerator {
    var state: UInt64

    mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
}

/// 조기 종료도 묶음도 없는 기준 전수 탐색(O3-01 전의 `PressReach.measure`). 느리므로 작은 배치에만 쓴다.
private enum ReferenceReach {
    private struct State: Hashable {
        var cur: SourceID
        var prev: SourceID?
        var lastCaps: SourceID?
        var lastFn: SourceID?
        var lastAssigned: SourceID?
    }

    private static func step(
        _ s: State, _ layout: KeyLayout, _ decide: (ListTracker) -> Decision
    ) -> State {
        var t = ListTracker()
        t.setForTesting(current: s.cur, previous: s.prev,
                        lastCaps: s.lastCaps, lastFn: s.lastFn, lastAssigned: s.lastAssigned)
        guard case .switchTo(let target) = decide(t) else { return s }
        t.observe(selected: target, layout: layout, inFlight: false)
        return State(cur: t.current ?? s.cur, prev: t.previous,
                     lastCaps: t.lastCaps, lastFn: t.lastFn, lastAssigned: t.last(in: .assigned))
    }

    private static func neighbors(_ s: State, _ layout: KeyLayout) -> [State] {
        [TriggerKey.caps, .fn].map { key in
            step(s, layout) { ListSwitcher.decide(key, current: s.cur, layout: layout, tracker: $0) }
        } + layout.sources(in: .assigned).map { id in
            step(s, layout) { _ in ListSwitcher.decideAssigned(id, current: s.cur, layout: layout) }
        }
    }

    /// 시작 상태들에서 갈 수 있는 모든 상태와 최단 거리.
    private static func distances(from start: [State], _ layout: KeyLayout) -> [State: Int] {
        var dist: [State: Int] = [:]
        for s in start { dist[s] = 0 }
        var queue = start
        var i = 0
        while i < queue.count {
            let x = queue[i]
            i += 1
            for y in neighbors(x, layout) where dist[y] == nil {
                dist[y] = dist[x]! + 1
                queue.append(y)
            }
        }
        return dist
    }

    static func measure(_ layout: KeyLayout) -> PressReach.Result? {
        let lists = SourceList.engineLists.map { layout.sources(in: $0) }
        let langs = Set(lists.flatMap { $0 })
        guard langs.count >= 2 else { return nil }
        func last(_ list: SourceList, _ c: SourceID) -> SourceID? {
            let ids = layout.sources(in: list)
            return ids.contains(c) ? c : ids.first
        }
        let start = langs.map { c in
            State(cur: c, prev: nil, lastCaps: last(.caps, c),
                  lastFn: last(.fn, c), lastAssigned: last(.assigned, c))
        }
        var counts: [Int: Int] = [:]
        var unreachable = 0
        for s in distances(from: start, layout).keys where s.prev != nil {
            var best: [SourceID: Int] = [:]
            for (state, d) in distances(from: [s], layout) {
                best[state.cur] = min(best[state.cur] ?? Int.max, d)
            }
            for t in langs where t != s.cur {
                if let d = best[t] { counts[d, default: 0] += 1 } else { unreachable += 1 }
            }
        }
        let total = counts.values.reduce(0, +) + unreachable
        let pct = total == 0 ? 0 : Int((Double(counts[1] ?? 0) / Double(total) * 100).rounded())
        return PressReach.Result(
            maxPresses: counts.keys.max() ?? 0, onePressPercent: pct, unreachable: unreachable)
    }
}
