import Foundation

/// 시스템 설정 > 키보드의 🌐 행 이름을 부르는 문구 키(09-12 조정 3차, 2026-12-20 사용자 결정).
/// macOS 27부터 행 이름이 「🌐 키를 누를 때 실행할 동작」으로 바뀌었고, 그 전 버전은 「🌐 키를 누르면」이다.
/// 기본 키는 옛 이름을, `.27` 키는 새 이름을 담는다(`PermissionGuide.pathKey`와 같은 방식).
public enum GlobeRowCopy {
    /// 새 행 이름을 쓰는 버전인가.
    public static func usesNewRowName(osMajor: Int) -> Bool { osMajor >= 27 }

    /// 그림 속 행 이름.
    public static func rowKey(osMajor: Int) -> String { key("setup.globe.row", osMajor) }

    /// 🌐 값이 권장과 다를 때의 경고.
    public static func noticeKey(osMajor: Int) -> String { key("globe.notice", osMajor) }

    /// 도움말·처음 설정 3단계의 권장 설명.
    public static func helpKey(osMajor: Int) -> String { key("help.notes.globe", osMajor) }

    private static func key(_ base: String, _ osMajor: Int) -> String {
        usesNewRowName(osMajor: osMajor) ? base + ".27" : base
    }
}
