import SwiftUI

struct ContactsView: View {
    @State private var searchText: String = ""
    @State private var showSortOptions: Bool = false

    let contacts: [User] = [
        User(id: "1", firstName: "Pavel", lastName: "Durov", phoneNumber: "+7 999 123 45 67", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "2", firstName: "Nikolai", lastName: "Durov", phoneNumber: "+7 999 234 56 78", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-3600)),
        User(id: "5", firstName: "Alex", lastName: "Smith", phoneNumber: "+1 555 123 45 67", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-7200)),
        User(id: "6", firstName: "Maria", lastName: "Johnson", phoneNumber: "+1 555 234 56 78", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "7", firstName: "Ivan", lastName: "Petrov", phoneNumber: "+7 999 345 67 89", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-86400)),
        User(id: "8", firstName: "Elena", lastName: "Volkova", phoneNumber: "+7 999 456 78 90", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "9", firstName: "Dmitry", lastName: "Kozlov", phoneNumber: "+7 999 567 89 01", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-1800)),
        User(id: "10", firstName: "Anna", lastName: "Smirnova", phoneNumber: "+7 999 678 90 12", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-43200)),
        User(id: "11", firstName: "Sergei", lastName: "Novikov", phoneNumber: "+7 999 789 01 23", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "12", firstName: "Olga", lastName: "Fedorova", phoneNumber: "+7 999 890 12 34", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-172800)),
    ]

    var filteredContacts: [User] {
        let sorted = contacts.sorted { $0.firstName < $1.firstName }
        if searchText.isEmpty {
            return sorted
        }
        return sorted.filter {
            $0.fullName.localizedCaseInsensitiveContains(searchText)
        }
    }

    // Group contacts by first letter
    var groupedContacts: [(String, [User])] {
        let dict = Dictionary(grouping: filteredContacts) { String($0.firstName.prefix(1)).uppercased() }
        return dict.sorted { $0.key < $1.key }
    }

    var body: some View {
        NavigationView {
            List {
                // Quick actions section
                Section {
                    HStack(spacing: 12) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(TGColors.primary)
                                .frame(width: 30, height: 30)
                            Image(systemName: "person.badge.plus")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.white)
                        }
                        Text("Invite Friends")
                            .font(.system(size: 16))
                    }
                    .padding(.vertical, 2)

                    HStack(spacing: 12) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(TGColors.green)
                                .frame(width: 30, height: 30)
                            Image(systemName: "location.fill")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.white)
                        }
                        Text("Find People Nearby")
                            .font(.system(size: 16))
                    }
                    .padding(.vertical, 2)
                }

                // Contacts grouped by letter
                ForEach(groupedContacts, id: \.0) { letter, users in
                    Section(header: Text(letter).font(.system(size: 14, weight: .semibold))) {
                        ForEach(users) { contact in
                            NavigationLink(destination: ProfileView(user: contact)) {
                                TGContactRow(user: contact)
                            }
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .searchable(text: $searchText, prompt: "Search")
            .navigationTitle("Contacts")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "plus")
                            .foregroundColor(TGColors.primary)
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Sort") {
                        showSortOptions = true
                    }
                    .foregroundColor(TGColors.primary)
                }
            }
            .actionSheet(isPresented: $showSortOptions) {
                ActionSheet(title: Text("Sort By"), buttons: [
                    .default(Text("First Name")),
                    .default(Text("Last Name")),
                    .default(Text("Last Seen")),
                    .cancel()
                ])
            }
        }
    }
}

struct TGContactRow: View {
    let user: User

    var body: some View {
        HStack(spacing: 12) {
            TGAvatar(
                initials: user.initials,
                color: TGColors.avatarColor(for: user.id),
                size: 44,
                isOnline: user.isOnline,
                fontSize: .system(size: 16, weight: .medium)
            )

            VStack(alignment: .leading, spacing: 2) {
                Text(user.fullName)
                    .font(.system(size: 16, weight: .medium))

                Text(user.isOnline ? "online" : lastSeenString)
                    .font(.system(size: 13))
                    .foregroundColor(user.isOnline ? TGColors.onlineGreen : .secondary)
            }
        }
        .padding(.vertical, 3)
    }

    private var lastSeenString: String {
        let interval = Date().timeIntervalSince(user.lastSeen)
        if interval < 60 {
            return "last seen just now"
        } else if interval < 3600 {
            let mins = Int(interval / 60)
            return "last seen \(mins) min ago"
        } else if interval < 86400 {
            let hours = Int(interval / 3600)
            return "last seen \(hours)h ago"
        } else if interval < 172800 {
            return "last seen yesterday"
        } else {
            return "last seen recently"
        }
    }
}
