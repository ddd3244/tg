import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        NavigationView {
            List {
                // User info header
                Section {
                    HStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(Color.blue)
                                .frame(width: 64, height: 64)
                            Text(appState.currentUser?.initials ?? "U")
                                .font(.title2)
                                .foregroundColor(.white)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            Text(appState.currentUser?.fullName ?? "User")
                                .font(.title3)
                                .fontWeight(.semibold)
                            Text(appState.currentUser?.phoneNumber ?? "")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }

                // Settings sections
                Section {
                    SettingsRow(icon: "moon.fill", color: .purple, title: "Appearance")
                    SettingsRow(icon: "bell.fill", color: .red, title: "Notifications and Sounds")
                    SettingsRow(icon: "lock.fill", color: .gray, title: "Privacy and Security")
                    SettingsRow(icon: "chart.bar.fill", color: .green, title: "Data and Storage")
                    SettingsRow(icon: "paintbrush.fill", color: .blue, title: "Chat Settings")
                }

                Section {
                    SettingsRow(icon: "folder.fill", color: .orange, title: "Chat Folders")
                    SettingsRow(icon: "iphone", color: .cyan, title: "Devices")
                    SettingsRow(icon: "globe", color: .purple, title: "Language")
                }

                Section {
                    SettingsRow(icon: "star.fill", color: .yellow, title: "TG Premium")
                }

                Section {
                    SettingsRow(icon: "questionmark.circle.fill", color: .blue, title: "Ask a Question")
                    SettingsRow(icon: "lightbulb.fill", color: .orange, title: "TG FAQ")
                }

                // Logout
                Section {
                    Button(action: {
                        appState.logout()
                    }) {
                        HStack {
                            Spacer()
                            Text("Log Out")
                                .foregroundColor(.red)
                            Spacer()
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Settings")
        }
    }
}

struct SettingsRow: View {
    let icon: String
    let color: Color
    let title: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.body)
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
                .background(color)
                .cornerRadius(6)

            Text(title)
                .font(.body)
        }
    }
}
