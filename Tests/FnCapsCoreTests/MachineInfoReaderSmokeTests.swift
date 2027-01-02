import Testing
@testable import FnCapsSystem

@Suite(.serialized)
struct MachineInfoReaderSmokeTests {
    @Test func readsWithoutCrash() {
        let model = MachineInfoReader.macModel()
        #expect(!model.isEmpty)

        let layout = MachineInfoReader.layoutType()
        #expect(["ANSI", "ISO", "JIS"].contains(layout) || layout.hasPrefix("unknown("))

        let keyboards = MachineInfoReader.keyboards()
        #expect(Set(keyboards).isSubset(of: ["built-in", "external"]))
        #expect(keyboards.count == Set(keyboards).count)

        let all = ([model, layout] + MachineInfoReader.keyboards()).joined(separator: "\n")
        #expect(!all.lowercased().contains("serial"))
    }

    /// 빌드 번호만 읽는다. 일련번호는 읽지 않는다(D-31).
    @Test func readsOSBuild() throws {
        let build = try #require(MachineInfoReader.osBuild())
        #expect(!build.isEmpty)
        #expect(!build.contains { $0.isNewline })
        #expect(!build.lowercased().contains("serial"))
    }
}
