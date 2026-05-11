import SwiftUI

struct ContactsView: View {
    @State private var searchText: String = ""

    let contacts: [User] = [
        User(id: "1", firstName: "Pavel", lastName: "Durov", phoneNumber: "+7 999 123 45 67", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "2", firstName: "Nikolai", lastName: "Durov", phoneNumber: "+7 999 234 56 78", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-3600)),
        User(id: "5", firstName: "Alex", lastName: "Smith", phoneNumber: "+1 555 123 45 67", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-7200)),
        User(id: "6", firstName: "Maria", lastName: "Johnson", phoneNumber: "+1 555 234 56 78", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "7", firstName: "Ivan", lastName: "Petrov", phoneNumber: "+7 999 345 67 89", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-86400)),
        User(id: "8", firstName: "Elena", lastName: "Volkova", phoneNumber: "+7 999 456 78 90", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "9", firstName: "Dmitry", lastName: "Kozlov", phoneNumber: "+7 999 567 89 01", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-1800)),
        User(id: "10", firstName: "Anna", lastName: "Smirnova", phoneNumber: "+7 999 678 90 12", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-43200)),
    ]

    var filteredContacts: [User] {
        let sorted = contacts.sorted { $0.firstName < $1.firstName }
        if searchText.isEmpty { return sorted }
        return sorted.filter { $0.fullName.localizedCaseInsensitiveContains(searchText) }
    }

    var groupedContacts: [(String, [User])] {
        let dict = Dictionary(grouping: filteredContacts) { String($0.firstName.prefix(1)).uppercased() }
        return dict.sorted { $0.key < $1.key }
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search
                HStack(spacing: TGColors.Spacing.sm) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(TGColors.midtoneGray)

                    TextField("Search contacts", text: $searchText)
                        .font(TGColors.Font.body)
                }
                .padding(.horizontal, TGColors.Spacing.md)
                .padding(.vertical, TGColors.Spacing.sm)
                .background(
                    RoundedRectangle(cornerRadius: TGColors.Radius.input)
                        .stroke(TGColors.border, lineWidth: 1)
                )
                .padding(.horizontal, TGColors.Spacing.lg)
                .padding(.vertical, TGColors.Spacing.sm)

                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 0) {
                        ForEach(groupedContacts, id: \.0) { letter, users in
                            // Section header
                            Text(letter)
                                .font(.system(size: 11, weight: .semibold))
                                .foregroundColor(TGColors.midtoneGray)
                                .tracking(0.5)
                                .padding(.horizontal, TGColors.Spacing.lg)
                                .padding(.top, TGColors.Spacing.lg)
                                .padding(.bottom, TGColors.Spacing.xs)

                            ForEach(users) { contact in
                                NavigationLink(destination: ProfileView(user: contact)) {
                                    MonoContactRow(user: contact)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
            }
            .background(TGColors.canvasWhite)
            .navigationTitle("Contacts")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "person.badge.plus")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(TGColors.textPrimary)
                    }
                }
            }
        }
    }
}

struct MonoContactRow: View {
    let user: User

    var body: some View {
        HStack(spacing: TGColors.Spacing.md) {
            MonoAvatar(
                initials: user.initials,
                color: TGColors.avatarColor(for: user.id),
                size: 40,
                isOnline: user.isOnline,
                fontSize: .system(size: 14, weight: .medium)
            )

            VStack(alignment: .leading, spacing: 2) {
                Text(user.fullName)
                    .font(TGColors.Font.bodyMedium)
                    .foregroundColor(TGColors.textPrimary)

                Text(user.isOnline ? "online" : lastSeenText)
                    .font(TGColors.Font.caption)
                    .foregroundColor(TGColors.midtoneGray)
            }

            Spacer()
        }
        .padding(.horizontal, TGColors.Spacing.lg)
        .padding(.vertical, TGColors.Spacing.sm)
    }

    private var lastSeenText: String {
        let interval = Date().timeIntervalSince(user.lastSeen)
        if interval < 60 { return "just now" }
        else if interval < 3600 { return "\(Int(interval / 60))m ago" }
        else if interval < 86400 { return "\(Int(interval / 3600))h ago" }
        else { return "recently" }
    }
}
