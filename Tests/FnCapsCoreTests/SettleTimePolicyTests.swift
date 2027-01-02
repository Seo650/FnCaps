import Foundation
import Testing
@testable import FnCapsCore

@Suite struct SettleTimePolicyTests {
    @Test func clamps() {
        #expect(SettleTimePolicy.clamp(200) == 150)
        #expect(SettleTimePolicy.clamp(-5) == 0)
        #expect(SettleTimePolicy.clamp(80) == 80)
    }

    // MARK: 저장값 읽기(A3-03)

    @Test func resolveFallsBackForNonNumbers() {
        #expect(SettleTimePolicy.resolve(stored: nil) == 80)
        #expect(SettleTimePolicy.resolve(stored: "80") == 80)
        #expect(SettleTimePolicy.resolve(stored: "10") == 80)
        #expect(SettleTimePolicy.resolve(stored: true) == 80)
        #expect(SettleTimePolicy.resolve(stored: false) == 80)
        #expect(SettleTimePolicy.resolve(stored: NSNumber(value: true)) == 80)
    }

    @Test func resolveFallsBackForNonFinite() {
        #expect(SettleTimePolicy.resolve(stored: Double.nan) == 80)
        #expect(SettleTimePolicy.resolve(stored: Double.infinity) == 80)
        #expect(SettleTimePolicy.resolve(stored: -Double.infinity) == 80)
    }

    /// 정수로 바꿀 수 없는 큰 수도 트랩 없이 허용 범위로 자른다.
    @Test func resolveClampsExtremes() {
        #expect(SettleTimePolicy.resolve(stored: NSNumber(value: Int.max)) == 150)
        #expect(SettleTimePolicy.resolve(stored: NSNumber(value: Int.min)) == 0)
        #expect(SettleTimePolicy.resolve(stored: NSNumber(value: UInt64.max)) == 150)
        #expect(SettleTimePolicy.resolve(stored: Double.greatestFiniteMagnitude) == 150)
        #expect(SettleTimePolicy.resolve(stored: -Double.greatestFiniteMagnitude) == 0)
    }

    @Test func resolveBoundaries() {
        let table: [(Double, Int)] = [
            (-1, 0), (-0.5, 0), (-0.4, 0), (0, 0), (0.4, 0), (0.5, 1), (1, 1),
            (79.4, 79), (79.5, 80), (149.5, 150), (150, 150), (150.4, 150), (150.5, 150), (151, 150),
        ]
        for (stored, expected) in table {
            #expect(SettleTimePolicy.resolve(stored: stored) == expected, "\(stored)")
        }
        #expect(SettleTimePolicy.resolve(stored: 0) == 0)
        #expect(SettleTimePolicy.resolve(stored: 1) == 1)
    }

    @Test func resolveReadsDefaultsObject() {
        let defaults = MemoryDefaults()
        let key = "keyHoldSettleMs"
        #expect(SettleTimePolicy.resolve(stored: defaults.object(forKey: key)) == 80)
        defaults.set(Int.max, forKey: key)
        #expect(SettleTimePolicy.resolve(stored: defaults.object(forKey: key)) == 150)
        defaults.set(Double.nan as Any, forKey: key)
        #expect(SettleTimePolicy.resolve(stored: defaults.object(forKey: key)) == 80)
        defaults.set(80.6 as Any, forKey: key)
        #expect(SettleTimePolicy.resolve(stored: defaults.object(forKey: key)) == 81)
    }

    @Test func decodedSanitizes() {
        #expect(SettleExceptions.decoded(Data("bad".utf8)) == [])
        let raw = [
            SettleException(bundleID: "com.a", ms: 500, off: true), SettleException(bundleID: "", ms: 1, off: true),
            SettleException(bundleID: "bad id!", ms: 1, off: true), SettleException(bundleID: "com.a", ms: 9, off: true),
        ]
        let out = SettleExceptions.decoded(SettleExceptions.encoded(raw))
        #expect(out == [SettleException(bundleID: "com.a", ms: 150, off: true)])
        let many = (0..<120).map { SettleException(bundleID: "app\($0)", ms: 1, off: true) }
        #expect(SettleExceptions.decoded(SettleExceptions.encoded(many)).count == 100)
    }

    @Test func adding() {
        let base = [SettleException(bundleID: "a", ms: 5, off: true)]
        let same = SettleExceptions.adding(base, bundleID: "a")
        #expect(same?.list == base && same?.index == 0)
        let new = SettleExceptions.adding(base, bundleID: "b")
        #expect(new?.index == 1 && new?.list.count == 2)
        #expect(SettleExceptions.adding(base, bundleID: "bad id") == nil)
    }
}
