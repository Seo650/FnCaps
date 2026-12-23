import Testing
@testable import FnCapsCore

/// 🌐 행 이름이 macOS 버전에 따라 바뀌는 문구 규칙(09-12 조정 3차).
@Suite struct GlobeRowCopyTests {
    @Test func newRowNameFrom27() {
        #expect(GlobeRowCopy.usesNewRowName(osMajor: 27))
        #expect(GlobeRowCopy.usesNewRowName(osMajor: 28))
        #expect(!GlobeRowCopy.usesNewRowName(osMajor: 26))
        #expect(!GlobeRowCopy.usesNewRowName(osMajor: 14))
    }

    @Test func keysFor27AndLater() {
        #expect(GlobeRowCopy.rowKey(osMajor: 27) == "setup.globe.row.27")
        #expect(GlobeRowCopy.noticeKey(osMajor: 27) == "globe.notice.27")
        #expect(GlobeRowCopy.helpKey(osMajor: 28) == "help.notes.globe.27")
    }

    @Test func legacyKeysBefore27() {
        #expect(GlobeRowCopy.rowKey(osMajor: 26) == "setup.globe.row")
        #expect(GlobeRowCopy.noticeKey(osMajor: 15) == "globe.notice")
        #expect(GlobeRowCopy.helpKey(osMajor: 14) == "help.notes.globe")
    }
}
