import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: TGColors.Spacing.lg) {
                    // Profile card
                    VStack(spacing: TGColors.Spacing.lg) {
                        MonoAvatar(
                            initials: appState.currentUser?.initials ?? "U",
                            color: TGColors.deepBlack,
                            size: 72,
                            fontSize: .system(size: 24, weight: .medium)
                        )

                        VStack(spacing: TGColors.Spacing.xs) {
                            Text(appState.currentUser?.fullName ?? "User")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(TGColors.deepBlack)

                            Text(appState.currentUser?.phoneNumber ?? "")
                                .font(TGColors.Font.body)
                                .foregroundColor(TGColors.midtoneGray)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, TGColors.Spacing.xxl)
                    .background(
                        RoundedRectangle(cornerRadius: TGColors.Radius.card)
                            .fill(TGColors.canvasWhite)
                            .overlay(
                                RoundedRectangle(cornerRadius: TGColors.Radius.card)
                                    .stroke(TGColors.border, lineWidth: 1)
                            )
                    )

                    // Account section
                    MonoSettingsSection(title: "Account") {
                        MonoSettingsItem(icon: "at", title: "Username", value: "@user")
                        MonoSettingsItem(icon: "textformat", title: "Bio", value: "Add")
                        MonoSettingsItem(icon: "camera", title: "Profile Photo")
                    }

                    // General section
                    MonoSettingsSection(title: "General") {
                        MonoSettingsItem(icon: "bell", title: "Notifications")
                        MonoSettingsItem(icon: "lock", title: "Privacy & Security")
                        MonoSettingsItem(icon: "arrow.up.arrow.down", title: "Data & Storage")
                        MonoSettingsItem(icon: "paintbrush", title: "Appearance")
                        MonoSettingsItem(icon: "globe", title: "Language", value: "English")
                    }

                    // Devices section
                    MonoSettingsSection(title: "Connections") {
                        MonoSettingsItem(icon: "laptopcomputer", title: "Devices", badge: "2")
                        MonoSettingsItem(icon: "folder", title: "Chat Folders")
                    }

                    // Support
                    MonoSettingsSection(title: "Support") {
                        MonoSettingsItem(icon: "questionmark.circle", title: "FAQ")
                        MonoSettingsItem(icon: "ladybug", title: "Report a Problem")
                    }

                    // Logout
                    Button(action: { appState.logout() }) {
                        Text("Log Out")
                            .font(TGColors.Font.bodyMedium)
                            .foregroundColor(TGColors.calloutRed)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(
                                RoundedRectangle(cornerRadius: TGColors.Radius.button)
                                    .stroke(TGColors.calloutRed.opacity(0.3), lineWidth: 1)
                            )
                    }

                    // Version
                    Text("v2.0 — TG Clone")
                        .font(TGColors.Font.caption)
                        .foregroundColor(TGColors.midtoneGray)
                        .padding(.top, TGColors.Spacing.sm)
                }
                .padding(.horizontal, TGColors.Spacing.lg)
                .padding(.vertical, TGColors.Spacing.lg)
            }
            .background(TGColors.canvasWhite)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - Settings Section
struct MonoSettingsSection: View {
    let title: String
    @ViewBuilder var content: () -> some View

    init(title: String, @ViewBuilder content: @escaping () -> some View) {
        self.title = title
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title.uppercased())
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(TGColors.midtoneGray)
                .tracking(0.5)
                .padding(.horizontal, TGColors.Spacing.lg)
                .padding(.bottom, TGColors.Spacing.sm)

            VStack(spacing: 0) {
                content()
            }
            .background(
                RoundedRectangle(cornerRadius: TGColors.Radius.card)
                    .fill(TGColors.canvasWhite)
                    .overlay(
                        RoundedRectangle(cornerRadius: TGColors.Radius.card)
                            .stroke(TGColors.border, lineWidth: 1)
                    )
            )
        }
    }
}

// MARK: - Settings Item
struct MonoSettingsItem: View {
    let icon: String
    let title: String
    var value: String? = nil
    var badge: String? = nil

    var body: some View {
        HStack(spacing: TGColors.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(TGColors.textPrimary)
                .frame(width: 24, height: 24)

            Text(title)
                .font(TGColors.Font.body)
                .foregroundColor(TGColors.textPrimary)

            Spacer()

            if let value = value {
                Text(value)
                    .font(TGColors.Font.body)
                    .foregroundColor(TGColors.midtoneGray)
            }

            if let badge = badge {
                Text(badge)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(TGColors.canvasWhite)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 2)
                    .background(
                        Capsule()
                            .fill(TGColors.deepBlack)
                    )
            }

            Image(systemName: "chevron.right")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(TGColors.midtoneGray)
        }
        .padding(.horizontal, TGColors.Spacing.lg)
        .padding(.vertical, TGColors.Spacing.md)
    }
}
