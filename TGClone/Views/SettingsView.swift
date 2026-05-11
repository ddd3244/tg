import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState
    @State private var showEditProfile = false

    var body: some View {
        NavigationView {
            List {
                // Profile header - Telegram style with colored background
                Section {
                    VStack(spacing: 0) {
                        // Header with gradient background
                        ZStack(alignment: .bottom) {
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    TGColors.primary.opacity(0.9),
                                    TGColors.primaryDark
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                            .frame(height: 160)

                            VStack(spacing: 8) {
                                // Avatar
                                ZStack {
                                    Circle()
                                        .fill(Color.white.opacity(0.2))
                                        .frame(width: 74, height: 74)
                                    Text(appState.currentUser?.initials ?? "U")
                                        .font(.system(size: 28, weight: .medium))
                                        .foregroundColor(.white)
                                }

                                // Name
                                Text(appState.currentUser?.fullName ?? "User")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(.white)

                                // Phone / status
                                Text(appState.currentUser?.phoneNumber ?? "+7 999 000 00 00")
                                    .font(.system(size: 14))
                                    .foregroundColor(.white.opacity(0.8))
                            }
                            .padding(.bottom, 16)
                        }
                    }
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                }

                // Account section
                Section {
                    TGSettingsRow(icon: "camera.fill", color: .blue, title: "Set Profile Photo")
                    TGSettingsRow(icon: "at", color: TGColors.primary, title: "Username", subtitle: "@username")
                    TGSettingsRow(icon: "info.circle.fill", color: TGColors.primary, title: "Bio", subtitle: "Add a few words about yourself")
                }

                // Settings section 1
                Section {
                    TGSettingsRow(icon: "key.fill", color: .orange, title: "Saved Messages")
                    TGSettingsRow(icon: "phone.arrow.up.right.fill", color: .green, title: "Recent Calls")
                    TGSettingsRow(icon: "bookmark.fill", color: .purple, title: "Saved Messages")
                    TGSettingsRow(icon: "laptop.and.iphone", color: TGColors.primary, title: "Devices", badge: "2")
                    TGSettingsRow(icon: "folder.fill", color: .cyan, title: "Chat Folders")
                }

                // Settings section 2
                Section {
                    TGSettingsRow(icon: "bell.fill", color: .red, title: "Notifications and Sounds")
                    TGSettingsRow(icon: "lock.fill", color: .gray, title: "Privacy and Security")
                    TGSettingsRow(icon: "arrow.up.arrow.down.circle.fill", color: .green, title: "Data and Storage")
                    TGSettingsRow(icon: "paintbrush.fill", color: .blue, title: "Appearance")
                    TGSettingsRow(icon: "power.circle.fill", color: .orange, title: "Power Saving")
                    TGSettingsRow(icon: "globe", color: .purple, title: "Language", subtitle: "English")
                }

                // Premium
                Section {
                    HStack(spacing: 12) {
                        Image(systemName: "star.fill")
                            .font(.body)
                            .foregroundColor(.white)
                            .frame(width: 30, height: 30)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [.purple, .blue, .cyan]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .cornerRadius(6)

                        VStack(alignment: .leading, spacing: 1) {
                            Text("Telegram Premium")
                                .font(.system(size: 16))
                            Text("Double limits, 4 GB uploads, and more")
                                .font(.system(size: 12))
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 2)
                }

                // Help
                Section {
                    TGSettingsRow(icon: "questionmark.circle.fill", color: TGColors.primary, title: "Ask a Question")
                    TGSettingsRow(icon: "text.book.closed.fill", color: .orange, title: "Telegram FAQ")
                    TGSettingsRow(icon: "ladybug.fill", color: .red, title: "Report a Problem")
                }

                // Logout
                Section {
                    Button(action: {
                        appState.logout()
                    }) {
                        HStack {
                            Spacer()
                            Text("Log Out")
                                .font(.system(size: 16))
                                .foregroundColor(.red)
                            Spacer()
                        }
                    }
                }

                // App info footer
                Section {
                    VStack(spacing: 2) {
                        Text("TG Clone for iOS")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                        Text("Version 2.0")
                            .font(.system(size: 13))
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .listRowBackground(Color.clear)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Edit") {
                        showEditProfile = true
                    }
                    .foregroundColor(TGColors.primary)
                }
            }
        }
    }
}

struct TGSettingsRow: View {
    let icon: String
    let color: Color
    let title: String
    var subtitle: String? = nil
    var badge: String? = nil

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(color)
                )

            Text(title)
                .font(.system(size: 16))

            Spacer()

            if let subtitle = subtitle {
                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.secondary)
            }

            if let badge = badge {
                Text(badge)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(
                        Capsule()
                            .fill(Color(.systemGray3))
                    )
            }
        }
        .padding(.vertical, 2)
    }
}
