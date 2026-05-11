import SwiftUI

struct ProfileView: View {
    let user: User?

    var body: some View {
        List {
            // Header section
            Section {
                VStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 100, height: 100)
                        Text(user?.initials ?? "?")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    }

                    Text(user?.fullName ?? "Unknown")
                        .font(.title2)
                        .fontWeight(.semibold)

                    Text(user?.isOnline == true ? "online" : "last seen recently")
                        .font(.subheadline)
                        .foregroundColor(user?.isOnline == true ? .green : .secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .listRowInsets(EdgeInsets())
                .listRowBackground(Color.clear)
            }

            // Info section
            Section {
                if let phone = user?.phoneNumber, !phone.isEmpty {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(phone)
                                .font(.body)
                            Text("mobile")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "phone.fill")
                            .foregroundColor(.blue)
                    }
                }
            }

            // Actions section
            Section {
                Button(action: {}) {
                    HStack {
                        Image(systemName: "bell.fill")
                            .foregroundColor(.blue)
                        Text("Notifications")
                        Spacer()
                        Text("Enabled")
                            .foregroundColor(.secondary)
                    }
                }

                Button(action: {}) {
                    HStack {
                        Image(systemName: "photo.fill")
                            .foregroundColor(.blue)
                        Text("Shared Media")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.secondary)
                    }
                }
            }

            // Danger zone
            Section {
                Button(action: {}) {
                    HStack {
                        Image(systemName: "hand.raised.fill")
                            .foregroundColor(.red)
                        Text("Block User")
                            .foregroundColor(.red)
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationBarTitleDisplayMode(.inline)
    }
}
