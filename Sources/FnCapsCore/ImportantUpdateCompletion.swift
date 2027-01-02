import Foundation

/// 중요 업데이트 창에서 시작한 업데이트를 마친 뒤 새 버전이 처음 실행될 때만 완료 팝업을 한 번 띄울지 판정한다.
///
/// - 대기 표지는 `ImportantUpdateView`에서 설치를 시작할 때만 남기고, 설치 실패나 일반 설정 창 업데이트에서는 지운다.
/// - 판정할 때는 유효한 영수증을 쓴 실행인지(`receiptWritten`)와 대상 버전이 현재 버전과 같은지를 함께 본다.
/// - 저장 값은 참·거짓과 무관하게 판정 직후 지워 재실행·롤백·오염 값이 다음 실행에 남지 않게 한다(T-05-16, T-Q261231-nfw-02).
public enum ImportantUpdateCompletion {
    /// 완료 팝업 대기 표지 키. 값은 대상 버전 문자열이다.
    public static let pendingVersionKey = "update.importantCompletionPending"

    /// 중요 업데이트 창에서 설치를 시작할 때 대상 버전을 남긴다.
    /// 버전 형식이 아니면 잘못된 표지를 두지 않게 지운다.
    public static func recordPending(defaults: UserDefaults?, targetVersion: String) {
        guard let defaults else { return }
        guard AppVersion(targetVersion) != nil else {
            defaults.removeObject(forKey: pendingVersionKey)
            return
        }
        defaults.set(targetVersion, forKey: pendingVersionKey)
    }

    /// 설치가 실패하거나 일반 설정 창에서 업데이트를 시작할 때 남은 표지를 지운다.
    public static func clearPending(defaults: UserDefaults?) {
        defaults?.removeObject(forKey: pendingVersionKey)
    }

    /// 시작 직후 한 번 부른다. 도우미가 띄워 유효한 영수증을 쓴 실행이고(`receiptWritten`),
    /// 저장된 대상 버전이 현재 버전과 같을 때만 참이다.
    public static func consumeIfEligible(
        defaults: UserDefaults?, currentVersion: String, receiptWritten: Bool
    ) -> Bool {
        guard let defaults else { return false }
        // 값과 무관하게 실행마다 표지를 지운다. 오염 값·오래된 실패 흔적이 다음 실행에 남지 않는다.
        defer { defaults.removeObject(forKey: pendingVersionKey) }
        // 일반 재실행·로그인 실행·롤백 재실행은 영수증을 쓰지 않으므로 모두 여기서 거른다.
        guard receiptWritten else { return false }
        guard let pending = defaults.string(forKey: pendingVersionKey),
              let expected = AppVersion(pending),
              let current = AppVersion(currentVersion) else { return false }
        return current == expected
    }
}
