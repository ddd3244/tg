import SwiftUI

struct ContactsView: View {
    @State private var searchText: String = ""

    let contacts: [User] = [
        User(id: "1", firstName: "Pavel", lastName: "Durov", phoneNumber: "+7 999 123 45 67", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "2", firstName: "Nikolai", lastName: "Durov", phoneNumber: "+7 999 234 56 78", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-3600)),
        User(id: "5", firstName: "Alex", lastName: "Smith", phoneNumber: "+1 555 123 45 67", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-7200)),
        User(id: "6", firstName: "Maria", lastName: "Johnson", phoneNumber: "+1 555 234 56 78", avatarURL: nil, isOnline: true, lastSeen: Date()),
        User(id: "7", firstName: "Ivan", lastName: "Petrov", phoneNumber: "+7 999 345 67 89", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-86400)),
    ]

    var filteredContacts: [User] {
        if searchText.isEmpty {
            return contacts
        }
        return contacts.filter {
            $0.fullName.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationView {
            List {
                // Invite section
                Section {
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "person.badge.plus")
                                .foregroundColor(.blue)
                            Text("Invite Friends")
                        }
                    }
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.blue)
                            Text("Find People Nearby")
                        }
                    }
                }

                // Contacts list
                Section(header: Text("Contacts")) {
                    ForEach(filteredContacts) { contact in
                        NavigationLink(destination: ProfileView(user: contact)) {
                            ContactRowView(user: contact)
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .searchable(text: $searchText, prompt: "Search contacts")
            .navigationTitle("Contacts")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}

struct ContactRowView: View {
    let user: User

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(avatarColor)
                    .frame(width: 44, height: 44)
                Text(user.initials)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
            }
            .overlay(alignment: .bottomTrailing) {
                if user.isOnline {
                    Circle()
                        .fill(.green)
                        .frame(width: 12, height: 12)
                        .overlay(
                            Circle()
                                .stroke(Color(.systemBackground), lineWidth: 2)
                        )
                }
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(user.fullName)
                    .font(.body)
                    .fontWeight(.medium)

                Text(user.isOnline ? "online" : lastSeenString)
                    .font(.caption)
                    .foregroundColor(user.isOnline ? .green : .secondary)
            }
        }
        .padding(.vertical, 2)
    }

    private var lastSeenString: String {
        let interval = Date().timeIntervalSince(user.lastSeen)
        if interval < 3600 {
            return "last seen \(Int(interval / 60)) min ago"
        } else if interval < 86400 {
            return "last seen \(Int(interval / 3600))h ago"
        } else {
            return "last seen recently"
        }
    }

    private var avatarColor: Color {
        let colors: [Color] = [.blue, .green, .orange, .purple, .pink, .red, .cyan]
        let index = abs(user.id.hashValue) % colors.count
        return colors[index]
    }
}
