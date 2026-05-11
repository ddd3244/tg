import SwiftUI

struct ProfileView: View {
    let user: User?

    var body: some View {
        List {
            // Profile header
            Section {
                VStack(spacing: 12) {
                    TGAvatar(
                        initials: user?.initials ?? "?",
                        color: TGColors.avatarColor(for: user?.id ?? "0"),
                        size: 100,
                        isOnline: user?.isOnline ?? false,
                        fontSize: .system(size: 36, weight: .medium)
                    )

                    Text(user?.fullName ?? "Unknown")
                        .font(.system(size: 22, weight: .semibold))

                    Text(user?.isOnline == true ? "online" : "last seen recently")
                        .font(.system(size: 14))
                        .foregroundColor(user?.isOnline == true ? TGColors.onlineGreen : .secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .listRowInsets(EdgeInsets())
                .listRowBackground(Color.clear)
            }

            // Action buttons row
            Section {
                HStack(spacing: 0) {
                    ProfileActionButton(icon: "phone.fill", title: "Call")
                    ProfileActionButton(icon: "video.fill", title: "Video")
                    ProfileActionButton(icon: "magnifyingglass", title: "Search")
                    ProfileActionButton(icon: "bell.fill", title: "Mute")
                }
                .listRowInsets(EdgeInsets())
                .listRowBackground(Color.clear)
            }

            // Info section
            Section {
                if let phone = user?.phoneNumber, !phone.isEmpty {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(phone)
                            .font(.system(size: 16))
                            .foregroundColor(TGColors.primary)
                        Text("mobile")
                            .font(.system(size: 12))
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text("@\(user?.firstName.lowercased() ?? "user")")
                        .font(.system(size: 16))
                        .foregroundColor(TGColors.primary)
                    Text("username")
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 4)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Life is about the people you meet 🌟")
                        .font(.system(size: 16))
                    Text("bio")
                        .font(.system(size: 12))
                        .foregroundColor(.secondary)
                }
                .padding(.vertical, 4)
            }

            // Media section
            Section {
                HStack {
                    Image(systemName: "photo.fill")
                        .foregroundColor(TGColors.primary)
                    Text("Photos & Videos")
                    Spacer()
                    Text("0")
                        .foregroundColor(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12))
                        .foregroundColor(Color(.tertiaryLabel))
                }

                HStack {
                    Image(systemName: "link")
                        .foregroundColor(TGColors.primary)
                    Text("Shared Links")
                    Spacer()
                    Text("0")
                        .foregroundColor(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12))
                        .foregroundColor(Color(.tertiaryLabel))
                }

                HStack {
                    Image(systemName: "doc.fill")
                        .foregroundColor(TGColors.primary)
                    Text("Files")
                    Spacer()
                    Text("0")
                        .foregroundColor(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12))
                        .foregroundColor(Color(.tertiaryLabel))
                }

                HStack {
                    Image(systemName: "music.note")
                        .foregroundColor(TGColors.primary)
                    Text("Voice Messages")
                    Spacer()
                    Text("0")
                        .foregroundColor(.secondary)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 12))
                        .foregroundColor(Color(.tertiaryLabel))
                }
            }

            // Notifications
            Section {
                HStack {
                    Text("Notifications")
                    Spacer()
                    Text("Enabled")
                        .foregroundColor(.secondary)
                }
            }

            // Groups in common
            Section(header: Text("Groups in common")) {
                HStack(spacing: 12) {
                    TGAvatar(
                        initials: "WC",
                        color: TGColors.avatarColor(for: "work"),
                        size: 40,
                        fontSize: .system(size: 14, weight: .medium)
                    )
                    VStack(alignment: .leading, spacing: 1) {
                        Text("Work Chat")
                            .font(.system(size: 15))
                        Text("4 members")
                            .font(.system(size: 12))
                            .foregroundColor(.secondary)
                    }
                }
            }

            // Danger zone
            Section {
                Button(action: {}) {
                    HStack {
                        Text("Block User")
                            .foregroundColor(.red)
                    }
                }
                Button(action: {}) {
                    HStack {
                        Text("Report")
                            .foregroundColor(.red)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ProfileActionButton: View {
    let icon: String
    let title: String

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(TGColors.primary)
                .frame(width: 44, height: 44)
                .background(
                    Circle()
                        .fill(TGColors.primary.opacity(0.1))
                )

            Text(title)
                .font(.system(size: 11))
                .foregroundColor(TGColors.primary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}
