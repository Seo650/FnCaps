import FnCapsCore
import SwiftUI

/// 처음 설정 2단계(손쉬운 사용 권한, UI-SPEC §6-2, APP-02·APP-22, 스케치 001 B1).
/// 「일반」 쪽 권한 상자를 재사용하지 않고 전용 화면으로 그린다(2026-11-14 사용자 결정).
/// 머리는 08.1 사용자 선택(2026-11-22)의 머리 B(앱 아이콘 + 제목 + 이유)를 쓰고 본문은 왼쪽 정렬이다.
/// macOS 27.3 이상은 「시스템 및 앱 보호 기능 오버라이드」 가로 3컷 그림(`PermissionOverrideGuideView`)을,
/// 그 아래는 기존 토글 안내 문구(`permission.path.27`·`permission.path.legacy`)를 보인다.
/// 허용됨 상태는 테두리 없는 상자에 초록 점과 「허용됨」을 보이고, 막힘 안내와 경고는 그대로 둔다.
/// 상태 값만 `model.snapshot`에서 읽는다.
struct SetupPermissionStep: View {
    @ObservedObject var model: AppModel
    /// macOS 버전. 렌더 하니스가 주입해 27.3 경계를 결정적으로 그린다.
    var osMajor: Int = ProcessInfo.processInfo.operatingSystemVersion.majorVersion
    var osMinor: Int = ProcessInfo.processInfo.operatingSystemVersion.minorVersion

    private var snapshot: AppSnapshot { model.snapshot }

    private var usesProtectionOverride: Bool {
        PermissionGuide.usesProtectionOverride(osMajor: osMajor, osMinor: osMinor)
    }

    private var pathKey: String {
        PermissionGuide.pathKey(osMajor: osMajor, osMinor: osMinor)
    }

    /// 이유 줄: 권한을 잃었으면 잃었다고 알리고(기존 `permission.lost`), 아니면 이유를 쓴다.
    private var reasonKey: String {
        snapshot.permissionPanel == .grant && snapshot.permissionLost
            ? "permission.lost"
            : "general.desc.permission"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SetupStepHeader(title: Text(verbatim: L("settings.permission.title")),
                            subtitle: L(reasonKey))
                .padding(.bottom, DS.groupSpacing)
            permissionBody
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// 권한 상태 → 막힘 안내 → 경고. 스케치 001 B1: 버튼은 아래 줄 가운데 자리(`OnboardingView.trailingButton`)로 옮겼다.
    @ViewBuilder
    private var permissionBody: some View {
        switch snapshot.permissionPanel {
        case .grant:
            if usesProtectionOverride {
                PermissionOverrideGuideView()
            } else {
                SettingsBox {
                    Text(verbatim: L(pathKey))
                        .font(DS.caption)
                        .foregroundStyle(.secondary)
                        .lineSpacing(DS.s(2))
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, DS.rowInset)
                        .padding(.vertical, DS.s(12))
                }
            }
        case .hidden:
            SettingsBox {
                HStack(spacing: DS.s(8)) {
                    StatusDot(color: DS.ok)
                        .accessibilityHidden(true)
                    Text(verbatim: L("settings.permission.granted"))
                        .font(DS.controlFont)
                        .foregroundStyle(.secondary)
                    Spacer(minLength: 0)
                }
                .padding(.horizontal, DS.rowInset)
                .padding(.vertical, DS.s(12))
                .accessibilityElement(children: .combine)
            }
        case .stuck, .stuckResetFailed:
            stuckNotes
        }
        warnings
            .padding(.top, DS.groupSpacing)
    }

    // MARK: 부품

    /// 권한이 막혔을 때의 안내. 상자를 만들지 않고 글과 버튼만 둔다(§6-2 「권한 잃음·막힘」).
    private var stuckNotes: some View {
        VStack(alignment: .leading, spacing: DS.s(8)) {
            Text(verbatim: L("permission.stuck.body"))
                .font(DS.caption)
                .foregroundStyle(.secondary)
                .lineSpacing(DS.s(2))
                .fixedSize(horizontal: false, vertical: true)
            Button(L("permission.stuck.button")) { model.resetPermission() }
                .buttonStyle(PillButtonStyle())
                .disabled(snapshot.resetting)
            if snapshot.permissionPanel == .stuckResetFailed {
                Text(verbatim: L("permission.relist"))
                    .font(DS.caption)
                    .foregroundStyle(.secondary)
                    .lineSpacing(DS.s(2))
                    .fixedSize(horizontal: false, vertical: true)
                Button(L("permission.button")) { model.openAccessibilitySettings() }
                    .buttonStyle(PillButtonStyle())
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// APP-02는 늘 보이고(닫기 없음), APP-22는 권한이 없으면 늘, 있으면 키 변경 앱이 실행 중이고
    /// 닫지 않았을 때만 보인다(D-40). 두 경고는 같은 폭(내용 폭 전체)이다.
    private var warnings: some View {
        VStack(spacing: DS.groupSpacing) {
            WarningNote(text: L("permission.warning"))
            if snapshot.permissionPanel == .grant {
                WarningNote(text: L("general.conflict.warning"))
            } else if snapshot.trusted, !snapshot.conflictApps.isEmpty, !snapshot.conflictDismissed {
                WarningNote(text: L("general.conflict.warning"),
                            onDismiss: { model.dismissConflictWarning() },
                            dismissLabel: L("general.conflict.dismiss"))
            }
        }
    }
}
