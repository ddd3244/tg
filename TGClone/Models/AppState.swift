import SwiftUI

class AppState: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var currentUser: User?

    func login(phoneNumber: String) {
        // Simulated login
        currentUser = User(
            id: UUID().uuidString,
            firstName: "User",
            lastName: "",
            phoneNumber: phoneNumber,
            avatarURL: nil,
            isOnline: true,
            lastSeen: Date()
        )
        isLoggedIn = true
    }

    func logout() {
        currentUser = nil
        isLoggedIn = false
    }
}
