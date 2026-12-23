import Foundation

/// 앱 안 업데이트의 서명 키 교체 규칙(SEC-03, D-01·D-02). 순수 판정과 상수만 두고
/// `SecRequirement` 생성·검사는 앱 타깃의 `UpdateSignature`가 한다.
public enum UpdateSigningPolicy {
    /// 앱 번들 식별자. 요건에 넣어 다음 키로 서명한 다른 앱을 거부한다(T-09-15).
    public static let bundleIdentifier = "io.github.seo650.fncaps"

    /// 「FnCaps Release Next」 인증서 SHA-1(소문자 40자리) 목록.
    /// 지정 요건의 leaf 해시는 SHA-1이다(SHA-256과 다름). 0.9.5 게시 뒤 이 설치본들의 값은
    /// 바꿀 수 없다(D-01 one-way). 지금 키로 서명한 이후 릴리스에서는 항목을 늘릴 수 있다.
    public static let nextLeafHashes: [String] = ["dad45d31e70266cf5abc04e01b383b5b4c86bc7c"]

    /// 소문자 16진 40자리인지 본다. 대문자·다른 길이·16진이 아닌 문자는 받지 않는다.
    public static func isValidLeafHash(_ hash: String) -> Bool {
        hash.count == 40 && hash.allSatisfy { "0123456789abcdef".contains($0) }
    }

    /// `build-app.sh`가 쓰는 요건과 같은 모양의 문자열을 만든다.
    public static func requirementText(leafHash: String) -> String? {
        guard isValidLeafHash(leafHash) else { return nil }
        return "identifier \"\(bundleIdentifier)\" and certificate leaf = H\"\(leafHash)\""
    }

    /// 유효한 해시만 요건 문자열로 바꾼다.
    public static var nextRequirementTexts: [String] {
        nextLeafHashes.compactMap { requirementText(leafHash: $0) }
    }

    /// 설치본 요건 통과 또는 다음 키 요건 하나라도 통과하면 받는다.
    public static func accepts(installedOK: Bool, nextKeyOK: [Bool]) -> Bool {
        installedOK || nextKeyOK.contains(true)
    }
}
