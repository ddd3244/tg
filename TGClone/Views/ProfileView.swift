import SwiftUI

struct ProfileView: View {
    let user: User?

    var body: some View {
        ScrollView {
            VStack(spacing: TGColors.Spacing.lg) {
                // Profile header
                VStack(spacing: TGColors.Spacing.md) {
                    MonoAvatar(
                        initials: user?.initials ?? "?",
                        color: TGColors.avatarColor(for: user?.id ?? "0"),
                        size: 88,
                        isOnline: user?.isOnline ?? false,
                        fontSize: .system(size: 28, weight: .medium)
                    )

                    VStack(spacing: TGColors.Spacing.xs) {
                        Text(user?.fullName ?? "Unknown")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(TGColors.deepBlack)

                        Text(user?.isOnline == true ? "online" : "last seen recently")
                            .font(TGColors.Font.caption)
                            .foregroundColor(TGColors.midtoneGray)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, TGColors.Spacing.xxl)

                // Action buttons
                HStack(spacing: TGColors.Spacing.md) {
                    MonoProfileAction(icon: "phone", title: "Call")
                    MonoProfileAction(icon: "video", title: "Video")
                    MonoProfileAction(icon: "magnifyingglass", title: "Search")
                    MonoProfileAction(icon: "bell.slash", title: "Mute")
                }
                .padding(.horizontal, TGColors.Spacing.lg)

                // Info card
                VStack(alignment: .leading, spacing: 0) {
                    if let phone = user?.phoneNumber, !phone.isEmpty {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(phone)
                                .font(TGColors.Font.body)
                                .foregroundColor(TGColors.textPrimary)
                            Text("mobile")
                                .font(TGColors.Font.caption)
                                .foregroundColor(TGColors.midtoneGray)
                        }
                        .padding(.horizontal, TGColors.Spacing.lg)
                        .padding(.vertical, TGColors.Spacing.md)

                        Rectangle().fill(TGColors.border).frame(height: 1).padding(.leading, TGColors.Spacing.lg)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        Text("@\(user?.firstName.lowercased() ?? "user")")
                            .font(TGColors.Font.body)
                            .foregroundColor(TGColors.textPrimary)
                        Text("username")
                            .font(TGColors.Font.caption)
                            .foregroundColor(TGColors.midtoneGray)
                    }
                    .padding(.horizontal, TGColors.Spacing.lg)
                    .padding(.vertical, TGColors.Spacing.md)

                    Rectangle().fill(TGColors.border).frame(height: 1).padding(.leading, TGColors.Spacing.lg)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Building something great.")
                            .font(TGColors.Font.body)
                            .foregroundColor(TGColors.textPrimary)
                        Text("bio")
                            .font(TGColors.Font.caption)
                            .foregroundColor(TGColors.midtoneGray)
                    }
                    .padding(.horizontal, TGColors.Spacing.lg)
                    .padding(.vertical, TGColors.Spacing.md)
                }
                .background(
                    RoundedRectangle(cornerRadius: TGColors.Radius.card)
                        .fill(TGColors.canvasWhite)
                        .overlay(
                            RoundedRectangle(cornerRadius: TGColors.Radius.card)
                                .stroke(TGColors.border, lineWidth: 1)
                        )
                )
                .padding(.horizontal, TGColors.Spacing.lg)

                // Media section
                VStack(spacing: 0) {
                    MonoMediaRow(icon: "photo", title: "Photos & Videos", count: "0")
                    Rectangle().fill(TGColors.border).frame(height: 1).padding(.leading, 56)
                    MonoMediaRow(icon: "link", title: "Shared Links", count: "0")
                    Rectangle().fill(TGColors.border).frame(height: 1).padding(.leading, 56)
                    MonoMediaRow(icon: "doc", title: "Files", count: "0")
                }
                .background(
                    RoundedRectangle(cornerRadius: TGColors.Radius.card)
                        .fill(TGColors.canvasWhite)
                        .overlay(
                            RoundedRectangle(cornerRadius: TGColors.Radius.card)
                                .stroke(TGColors.border, lineWidth: 1)
                        )
                )
                .padding(.horizontal, TGColors.Spacing.lg)

                // Danger zone
                Button(action: {}) {
                    Text("Block User")
                        .font(TGColors.Font.bodyMedium)
                        .foregroundColor(TGColors.calloutRed)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                        .background(
                            RoundedRectangle(cornerRadius: TGColors.Radius.button)
                                .stroke(TGColors.calloutRed.opacity(0.3), lineWidth: 1)
                        )
                }
                .padding(.horizontal, TGColors.Spacing.lg)
            }
            .padding(.vertical, TGColors.Spacing.lg)
        }
        .background(TGColors.canvasWhite)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct MonoProfileAction: View {
    let icon: String
    let title: String

    var body: some View {
        VStack(spacing: TGColors.Spacing.sm) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(TGColors.textPrimary)
                .frame(width: 44, height: 44)
                .background(
                    RoundedRectangle(cornerRadius: TGColors.Radius.input)
                        .stroke(TGColors.border, lineWidth: 1)
                )

            Text(title)
                .font(TGColors.Font.caption)
                .foregroundColor(TGColors.midtoneGray)
        }
        .frame(maxWidth: .infinity)
    }
}

struct MonoMediaRow: View {
    let icon: String
    let title: String
    let count: String

    var body: some View {
        HStack(spacing: TGColors.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(TGColors.textPrimary)
                .frame(width: 24)

            Text(title)
                .font(TGColors.Font.body)
                .foregroundColor(TGColors.textPrimary)

            Spacer()

            Text(count)
                .font(TGColors.Font.body)
                .foregroundColor(TGColors.midtoneGray)

            Image(systemName: "chevron.right")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(TGColors.midtoneGray)
        }
        .padding(.horizontal, TGColors.Spacing.lg)
        .padding(.vertical, TGColors.Spacing.md)
    }
}
