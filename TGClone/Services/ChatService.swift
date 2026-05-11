import Foundation

class ChatService: ObservableObject {
    @Published var chats: [Chat] = []
    @Published var messages: [String: [Message]] = [:]

    init() {
        loadMockData()
    }

    private func loadMockData() {
        let users = [
            User(id: "1", firstName: "Pavel", lastName: "Durov", phoneNumber: "+1234567890", avatarURL: nil, isOnline: true, lastSeen: Date()),
            User(id: "2", firstName: "Nikolai", lastName: "Durov", phoneNumber: "+1234567891", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-3600)),
            User(id: "3", firstName: "Telegram", lastName: "", phoneNumber: "+1234567892", avatarURL: nil, isOnline: true, lastSeen: Date()),
            User(id: "4", firstName: "Saved", lastName: "Messages", phoneNumber: "", avatarURL: nil, isOnline: true, lastSeen: Date()),
            User(id: "5", firstName: "Alex", lastName: "Smith", phoneNumber: "+1234567893", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-7200)),
        ]

        let mockMessages: [(String, String, String, TimeInterval)] = [
            ("chat1", "1", "Pavel Durov", -60),
            ("chat2", "2", "Nikolai Durov", -300),
            ("chat3", "3", "Telegram", -600),
            ("chat4", "4", "You", -1800),
            ("chat5", "5", "Alex Smith", -3600),
        ]

        let messageTexts = [
            "Hey! Check out the new update",
            "The algorithm is ready for review",
            "Welcome to Telegram!",
            "Remember to buy groceries",
            "See you tomorrow at the meeting",
        ]

        var allMessages: [String: [Message]] = [:]
        var allChats: [Chat] = []

        for (index, mock) in mockMessages.enumerated() {
            let msg = Message(
                id: UUID().uuidString,
                chatId: mock.0,
                senderId: mock.1,
                senderName: mock.2,
                text: messageTexts[index],
                timestamp: Date().addingTimeInterval(mock.3),
                isRead: index > 1,
                isEdited: false
            )

            allMessages[mock.0] = [msg]

            let chat = Chat(
                id: mock.0,
                title: users[index].fullName,
                lastMessage: msg,
                unreadCount: index < 2 ? (index + 1) : 0,
                avatarURL: nil,
                isGroup: index == 2,
                isPinned: index == 0,
                isMuted: index == 3,
                members: [users[index]]
            )
            allChats.append(chat)
        }

        self.messages = allMessages
        self.chats = allChats
    }

    func sendMessage(chatId: String, text: String, senderId: String, senderName: String) {
        let message = Message(
            id: UUID().uuidString,
            chatId: chatId,
            senderId: senderId,
            senderName: senderName,
            text: text,
            timestamp: Date(),
            isRead: false,
            isEdited: false
        )

        if messages[chatId] != nil {
            messages[chatId]?.append(message)
        } else {
            messages[chatId] = [message]
        }

        if let index = chats.firstIndex(where: { $0.id == chatId }) {
            chats[index].lastMessage = message
        }
    }
}
