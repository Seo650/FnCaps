import Foundation
import Testing
@testable import FnCapsCore

/// 서명 키 교체 규칙(SEC-03, D-01·D-02)을 권한 없이 시험한다.
@Suite struct UpdateSigningPolicyTests {
    /// 「FnCaps Release Next」 인증서 SHA-1. 09-03 Task 3에서 사용자가 embed로 정했다(D-01).
    private let nextHash = "dad45d31e70266cf5abc04e01b383b5b4c86bc7c"
    /// 지금 릴리스 키 SHA-1(D-07). 다음 키 목록에 들어가면 안 된다.
    private let currentHash = "2bb08505ff4325e5669c53b04ad550ad51042f7b"

    // MARK: OR 판정 (D-02, D-06 (1))

    @Test func acceptsWhenInstalledRequirementPasses() {
        #expect(UpdateSigningPolicy.accepts(installedOK: true, nextKeyOK: []))
        #expect(UpdateSigningPolicy.accepts(installedOK: true, nextKeyOK: [false]))
    }

    @Test func acceptsWhenNextKeyRequirementPasses() {
        #expect(UpdateSigningPolicy.accepts(installedOK: false, nextKeyOK: [true]))
        #expect(UpdateSigningPolicy.accepts(installedOK: false, nextKeyOK: [false, true]))
    }

    @Test func rejectsWhenNeitherRequirementPasses() {
        #expect(!UpdateSigningPolicy.accepts(installedOK: false, nextKeyOK: [false]))
        #expect(!UpdateSigningPolicy.accepts(installedOK: false, nextKeyOK: []))
    }

    // MARK: 요건 문자열

    @Test func requirementTextHasBundleIdentifierAndLeafHash() {
        #expect(UpdateSigningPolicy.bundleIdentifier == "io.github.seo650.fncaps")
        #expect(UpdateSigningPolicy.requirementText(leafHash: nextHash)
                == "identifier \"io.github.seo650.fncaps\" and certificate leaf = H\"\(nextHash)\"")
    }

    @Test func requirementTextRejectsMalformedHashes() {
        #expect(UpdateSigningPolicy.requirementText(leafHash: nextHash.uppercased()) == nil)
        #expect(UpdateSigningPolicy.requirementText(leafHash: String(nextHash.dropLast())) == nil)
        #expect(UpdateSigningPolicy.requirementText(leafHash: nextHash + "0") == nil)
        #expect(UpdateSigningPolicy.requirementText(
            leafHash: String(nextHash.dropLast()) + "g") == nil)
        #expect(UpdateSigningPolicy.requirementText(leafHash: "") == nil)
    }

    // MARK: 박힌 값 (T-09-16)

    @Test func nextLeafHashesArePinnedToOneValidHash() {
        #expect(UpdateSigningPolicy.nextLeafHashes == [nextHash])
        #expect(UpdateSigningPolicy.isValidLeafHash(nextHash))
        #expect(UpdateSigningPolicy.nextRequirementTexts.count == 1)
    }

    @Test func nextLeafHashesExcludeCurrentKey() {
        #expect(!UpdateSigningPolicy.nextLeafHashes.isEmpty)
        #expect(UpdateSigningPolicy.nextLeafHashes.allSatisfy(UpdateSigningPolicy.isValidLeafHash))
        #expect(!UpdateSigningPolicy.nextLeafHashes.contains(currentHash))
    }
}
