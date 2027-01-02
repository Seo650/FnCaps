import Foundation
import Testing
@testable import FnCapsCore

/// 중요 업데이트 표시 파싱·판정(D-15, D-16, D-19). 네트워크·화면은 부르지 않는다.
@Suite struct ImportantNoticeTests {
    /// 저장소 뿌리. `Tests/FnCapsCoreTests/<이 파일>`에서 세 단계 위다(LocalizationParityTests와 같다).
    static var repoRoot: URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
    }

    /// 06-01이 만든 형식 견본. 공개 저장소에는 packaging이 없으므로 없으면 건너뛴다.
    static var sampleURL: URL {
        repoRoot.appendingPathComponent("packaging/release-notes/examples/important.md")
    }

    static var sampleExists: Bool {
        FileManager.default.fileExists(atPath: sampleURL.path)
    }

    // MARK: 견본 파일

    @Test(.enabled(if: ImportantNoticeTests.sampleExists))
    func sampleFileParses() throws {
        let text = try String(contentsOf: Self.sampleURL, encoding: .utf8)
        let notice = try #require(ImportantNotice.parse(text))
        #expect(notice.below == "1.2.3")
        #expect(!notice.english.isEmpty)
        #expect(Set(notice.localized.keys) == Set(ImportantNotice.languages))
        #expect(notice.localized["ko"] != nil)
    }

    // MARK: parse 실패

    @Test func missingMarkerIsNil() {
        #expect(ImportantNotice.parse("Some release notes.\n\nNothing important here.") == nil)
    }

    @Test func headerWithoutCommentIsNil() {
        let body = "## Important\n\nFixed a bug.\n\n- Nothing else changes."
        #expect(ImportantNotice.parse(body) == nil)
    }

    @Test func missingClosingLineIsNil() {
        let body = "## Important\n\nFixed a bug.\n\n<!-- fncaps:important below=1.2.3\nko: 고쳤습니다."
        #expect(ImportantNotice.parse(body) == nil)
    }

    @Test func unreadableBelowIsNil() {
        let body = "## Important\n\nFixed a bug.\n\n<!-- fncaps:important below=abc\nko: 고쳤습니다.\n-->"
        #expect(ImportantNotice.parse(body) == nil)
    }

    @Test func emptyEnglishIsNil() {
        let body = "## Important\n\n\n\n<!-- fncaps:important below=1.2.3\nko: 고쳤습니다.\n-->"
        #expect(ImportantNotice.parse(body) == nil)
    }

    // MARK: parse 성공

    @Test func crlfParsesLikeLf() throws {
        let body = """
        ## Important

        Fixed a bug.

        <!-- fncaps:important below=1.2.3
        ko: 고쳤습니다.
        ja: 修正しました。
        -->
        """
        let lf = try #require(ImportantNotice.parse(body))
        let crlf = try #require(ImportantNotice.parse(body.replacingOccurrences(of: "\n", with: "\r\n")))
        #expect(lf == crlf)
    }

    @Test func duplicateAndUnknownCodesAreHandled() throws {
        let body = """
        ## Important

        Fixed a bug.

        <!-- fncaps:important below=1.2.3
        ko: 첫 줄
        ko: 둘째 줄
        pt: ignorado
        de:ohne Abstand
        ja: 修正しました。
        -->
        """
        let notice = try #require(ImportantNotice.parse(body))
        #expect(notice.localized["ko"] == "첫 줄")
        #expect(notice.localized["pt"] == nil)
        #expect(notice.localized["de"] == nil)
        #expect(notice.localized["ja"] == "修正しました。")
    }

    @Test func englishLinesSplitIntoItems() throws {
        let body = """
        ## Important

        - Fixed a bug.
        - Another line here.

        <!-- fncaps:important below=1.2.3
        ko: 고쳤습니다.
        -->
        """
        let notice = try #require(ImportantNotice.parse(body))
        #expect(notice.lines(language: "en") == ["Fixed a bug.", "Another line here."])
        #expect(notice.english == "Fixed a bug.\nAnother line here.")
    }

    @Test func legacySingleParagraphStillParses() throws {
        // 0.9.3~0.9.5 시절 한 줄 영어 문단과 한 줄 한국어 노트.
        let body = """
        ## Important

        Fixed: after your Mac woke from sleep, switching with Caps Lock could stop working.

        <!-- fncaps:important below=1.2.3
        ko: 고쳤습니다: 잠자기에서 깨어난 뒤 Caps Lock 전환이 멈출 수 있던 문제.
        -->
        """
        let notice = try #require(ImportantNotice.parse(body))
        #expect(notice.lines(language: "en") == [
            "Fixed: after your Mac woke from sleep, switching with Caps Lock could stop working.",
        ])
        #expect(notice.lines(language: "ko") == [
            "고쳤습니다: 잠자기에서 깨어난 뒤 Caps Lock 전환이 멈출 수 있던 문제.",
        ])
        #expect(notice.lines(language: "fr") == notice.lines(language: "en"))
    }

    // MARK: 명사형 줄 목록·0.9.5 하위 호환

    /// 0.9.5 이하 앱의 `ImportantNotice.parse` 규칙을 그대로 옮긴 시험용 구현.
    /// 영어 절은 비지 않은 줄을 공백 하나로 잇고, 언어 줄은 같은 코드의 첫 줄만 쓴다.
    private func parseLegacy095(_ body: String) -> (english: String, localized: [String: String])? {
        let normalized = body
            .replacingOccurrences(of: "\r\n", with: "\n")
            .replacingOccurrences(of: "\r", with: "\n")
        let lines = normalized.components(separatedBy: "\n")
        guard let headerIndex = lines.firstIndex(where: {
            $0.trimmingCharacters(in: .whitespaces) == "## Important"
        }) else { return nil }

        var englishParts: [String] = []
        var openIndex: Int?
        var below: String?
        var i = headerIndex + 1
        while i < lines.count {
            let trimmed = lines[i].trimmingCharacters(in: .whitespaces)
            if trimmed.hasPrefix("#") { break }
            if trimmed.hasPrefix("<!-- fncaps:important"), let range = trimmed.range(of: "below=") {
                let token = trimmed[range.upperBound...].prefix { !$0.isWhitespace }
                openIndex = i
                below = String(token)
                break
            }
            if !trimmed.isEmpty { englishParts.append(trimmed) }
            i += 1
        }
        guard let openIndex, let below, AppVersion(below) != nil else { return nil }

        var localized: [String: String] = [:]
        var closed = false
        var j = openIndex + 1
        while j < lines.count {
            let trimmed = lines[j].trimmingCharacters(in: .whitespaces)
            if trimmed == "-->" { closed = true; break }
            if let colon = trimmed.firstIndex(of: ":"),
               trimmed[trimmed.index(after: colon)...].first == " " {
                let code = String(trimmed[trimmed.startIndex..<colon])
                if ImportantNotice.languages.contains(code), localized[code] == nil {
                    let after = trimmed[trimmed.index(after: colon)...]
                    let value = String(after.drop { $0 == " " })
                    let cleaned = ImportantNotice.clean(value)
                    if !cleaned.isEmpty { localized[code] = cleaned }
                }
            }
            j += 1
        }
        guard closed else { return nil }

        let english = ImportantNotice.clean(englishParts.joined(separator: " "))
        guard !english.isEmpty else { return nil }
        return (english, localized)
    }

    @Test(.enabled(if: ImportantNoticeTests.sampleExists))
    func legacy095ParserPreservesAllItemsInSample() throws {
        let text = try String(contentsOf: Self.sampleURL, encoding: .utf8)
        let notice = try #require(ImportantNotice.parse(text))
        let legacy = try #require(parseLegacy095(text))

        // 새 견본은 9개 언어 모두 2개 항목.
        let englishItems = notice.lines(language: "en")
        #expect(englishItems.count == 2)
        for item in englishItems {
            #expect(legacy.english.contains(item))
            #expect(!item.hasPrefix("- "))
            #expect(!item.hasPrefix("•"))
        }
        #expect(notice.english.count <= ImportantNotice.maxLength)

        for code in ImportantNotice.languages {
            let items = notice.lines(language: code)
            #expect(items.count == 2, "\(code)")
            #expect(legacy.localized[code] != nil, "\(code)")
            let legacyText = legacy.localized[code] ?? ""
            for item in items {
                #expect(legacyText.contains(item), "\(code): \(item)")
                #expect(!item.hasPrefix("- "))
                #expect(!item.hasPrefix("•"))
            }
            #expect(notice.text(language: code) == items.joined(separator: "\n"))
            #expect(notice.text(language: code).count <= ImportantNotice.maxLength)
            let offered = try #require(ImportantNotice.offer(
                body: text, latest: "1.2.3", currentVersion: "1.2.2", language: code))
            #expect(offered.lines == items)
        }
    }

    @Test func legacy095ParserPreservesMultipleItems() throws {
        let items: [String] = ["첫째 항목", "둘째 항목", "셋째 항목"]
        let codes = ImportantNotice.languages
        let english = items.map { "- English \($0)" }
        let localized = codes.map { code in
            "\(code): " + items.map { "\(code) \($0)" }.joined(separator: " • ")
        }
        let body = ([
            "## Important", "",
        ] + english + [
            "",
            "<!-- fncaps:important below=1.2.3",
        ] + localized + [
            "-->",
        ]).joined(separator: "\n")

        let notice = try #require(ImportantNotice.parse(body))
        let legacy = try #require(parseLegacy095(body))

        #expect(notice.lines(language: "en") == items.map { "English \($0)" })
        for item in items { #expect(legacy.english.contains("English \(item)")) }

        for code in codes {
            let expected = items.map { "\(code) \($0)" }
            #expect(notice.lines(language: code) == expected)
            #expect(legacy.localized[code] != nil)
            for item in expected {
                #expect((legacy.localized[code] ?? "").contains(item), "\(code): \(item)")
            }
        }

        // 음성 대조: 같은 코드를 두 줄로 쓰면 0.9.5 이하는 둘째 줄을 버려 둘째 항목이 잘린다.
        let duplicateBody = """
        ## Important

        - English first
        - English second

        <!-- fncaps:important below=1.2.3
        ko: 첫 항목
        ko: 둘째 항목
        -->
        """
        let duplicateLegacy = try #require(parseLegacy095(duplicateBody))
        #expect(duplicateLegacy.localized["ko"] == "첫 항목")
        #expect(!(duplicateLegacy.localized["ko"] ?? "").contains("둘째 항목"))
        let duplicateNotice = try #require(ImportantNotice.parse(duplicateBody))
        #expect(duplicateNotice.lines(language: "ko") == ["첫 항목"])
    }

    @Test func itemParsingRemovesControlsAndEmptyPieces() throws {
        let body = """
        ## Important

        - \u{202E}first\u{0007} item
        - first • • second
        - \u{2066}

        <!-- fncaps:important below=1.2.3
        ko: \u{202E}첫\u{0007} 항목 •  • 둘째 항목 • \u{2066}
        -->
        """
        let notice = try #require(ImportantNotice.parse(body))
        #expect(notice.lines(language: "en") == ["first item", "first", "second"])
        #expect(notice.lines(language: "ko") == ["첫 항목", "둘째 항목"])
        for line in notice.localized.values {
            #expect(!line.contains("\u{202E}"))
            #expect(!line.contains("\u{2066}"))
            #expect(!line.contains("\u{0007}"))
        }
    }

    @Test func itemListCapsTotalLength() throws {
        let longItem = String(repeating: "항목", count: 20)
        let line = Array(repeating: longItem, count: 200).joined(separator: " • ")
        let body = "## Important\n\n- \(line)\n\n<!-- fncaps:important below=1.2.3\nko: \(line)\n-->"
        let notice = try #require(ImportantNotice.parse(body))
        for language in ["en", "ko"] {
            let items = notice.lines(language: language)
            #expect(!items.isEmpty)
            #expect(items.allSatisfy { !$0.isEmpty })
            #expect(items.joined(separator: "\n").count <= ImportantNotice.maxLength, "\(language)")
        }
        #expect(notice.text(language: "ko").count <= ImportantNotice.maxLength)
    }

    @Test func offerLinesSplitOnNewline() {
        #expect(ImportantOffer(version: "1.0", text: "한 항목").lines == ["한 항목"])
        #expect(ImportantOffer(version: "1.0", text: "첫 항목\n둘째 항목").lines == ["첫 항목", "둘째 항목"])
        #expect(ImportantOffer(version: "1.0", text: "첫 항목\n\n둘째 항목").lines == ["첫 항목", "둘째 항목"])
    }

    // MARK: text

    @Test func textFallsBackToEnglish() throws {
        let body = """
        ## Important

        Fixed a bug.

        <!-- fncaps:important below=1.2.3
        ko: 고쳤습니다.
        -->
        """
        let notice = try #require(ImportantNotice.parse(body))
        #expect(notice.text(language: "ko") == "고쳤습니다.")
        #expect(notice.text(language: "en") == "Fixed a bug.")
        #expect(notice.text(language: "fr") == "Fixed a bug.")
    }

    @Test func emptyLanguageLineFallsBackToEnglish() throws {
        let body = "## Important\n\nFixed a bug.\n\n<!-- fncaps:important below=1.2.3\nko: \u{202E}\u{2066}\n-->"
        let notice = try #require(ImportantNotice.parse(body))
        #expect(notice.localized["ko"] == nil)
        #expect(notice.text(language: "ko") == "Fixed a bug.")
    }

    // MARK: clean

    @Test func cleanRemovesControlsAndDirectionals() {
        let dirty = "\u{202E}abc\u{2066}\tdef\u{0007}  "
        #expect(ImportantNotice.clean(dirty) == "abcdef")
    }

    @Test func cleanCapsLength() {
        #expect(ImportantNotice.clean(String(repeating: "a", count: 4500)).count == 4000)
        #expect(ImportantNotice.clean(String(repeating: "가", count: 4000)).count == 4000)
    }

    // MARK: offer

    @Test func offerAppliesOnlyBelowMarker() throws {
        let body = """
        ## Important

        Fixed a bug.

        <!-- fncaps:important below=1.2.3
        ko: 고쳤습니다.
        -->
        """
        let offered = ImportantNotice.offer(body: body, latest: "1.2.3", currentVersion: "1.2.2", language: "ko")
        #expect(offered == ImportantOffer(version: "1.2.3", text: "고쳤습니다."))
        #expect(ImportantNotice.offer(body: body, latest: "1.2.3", currentVersion: "1.2.3", language: "ko") == nil)
        #expect(ImportantNotice.offer(body: nil, latest: "1.2.3", currentVersion: "1.0", language: "ko") == nil)
        #expect(ImportantNotice.offer(body: body, latest: "1.2.3", currentVersion: "dev", language: "ko") == nil)
    }

    // MARK: activatesOnShow

    @Test func activationWindowIsFirstMinute() {
        let launched = Date(timeIntervalSince1970: 1_000_000)
        #expect(ImportantNotice.launchActivationWindow == 60)
        #expect(ImportantNotice.activatesOnShow(launchedAt: launched, now: launched))
        #expect(ImportantNotice.activatesOnShow(launchedAt: launched, now: launched.addingTimeInterval(59)))
        #expect(!ImportantNotice.activatesOnShow(launchedAt: launched, now: launched.addingTimeInterval(60)))
        #expect(!ImportantNotice.activatesOnShow(launchedAt: launched, now: launched.addingTimeInterval(3600)))
        #expect(!ImportantNotice.activatesOnShow(launchedAt: launched, now: launched.addingTimeInterval(-1)))
    }
}
