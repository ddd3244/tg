import Foundation

class ChatService: ObservableObject {
    @Published var chats: [Chat] = []
    @Published var messages: [String: [Message]] = [:]

    init() {
        loadMockData()
    }

    private func loadMockData() {
        let users = [
            User(id: "1", firstName: "Pavel", lastName: "Durov", phoneNumber: "+7 999 123 45 67", avatarURL: nil, isOnline: true, lastSeen: Date()),
            User(id: "2", firstName: "Nikolai", lastName: "Durov", phoneNumber: "+7 999 234 56 78", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-3600)),
            User(id: "3", firstName: "Telegram", lastName: "News", phoneNumber: "", avatarURL: nil, isOnline: true, lastSeen: Date()),
            User(id: "4", firstName: "Saved", lastName: "Messages", phoneNumber: "", avatarURL: nil, isOnline: true, lastSeen: Date()),
            User(id: "5", firstName: "Alex", lastName: "Smith", phoneNumber: "+1 555 123 45 67", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-7200)),
            User(id: "6", firstName: "Maria", lastName: "Johnson", phoneNumber: "+1 555 234 56 78", avatarURL: nil, isOnline: true, lastSeen: Date()),
            User(id: "7", firstName: "Ivan", lastName: "Petrov", phoneNumber: "+7 999 345 67 89", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-86400)),
            User(id: "8", firstName: "Elena", lastName: "Volkova", phoneNumber: "+7 999 456 78 90", avatarURL: nil, isOnline: true, lastSeen: Date()),
            User(id: "9", firstName: "Dmitry", lastName: "Kozlov", phoneNumber: "+7 999 567 89 01", avatarURL: nil, isOnline: false, lastSeen: Date().addingTimeInterval(-1800)),
            User(id: "10", firstName: "Work", lastName: "Chat", phoneNumber: "", avatarURL: nil, isOnline: true, lastSeen: Date()),
        ]

        // Chat 1: Pavel Durov - long conversation
        let chat1Messages: [Message] = [
            Message(id: "m1", chatId: "chat1", senderId: "1", senderName: "Pavel Durov", text: "Hey! Have you seen the latest update?", timestamp: Date().addingTimeInterval(-3600), isRead: true, isEdited: false),
            Message(id: "m2", chatId: "chat1", senderId: "self", senderName: "You", text: "Not yet, what's new?", timestamp: Date().addingTimeInterval(-3500), isRead: true, isEdited: false),
            Message(id: "m3", chatId: "chat1", senderId: "1", senderName: "Pavel Durov", text: "We added stories, new reactions, and the UI got a major redesign. Everything is faster now", timestamp: Date().addingTimeInterval(-3400), isRead: true, isEdited: false),
            Message(id: "m4", chatId: "chat1", senderId: "self", senderName: "You", text: "That sounds amazing! I'll update right now", timestamp: Date().addingTimeInterval(-3300), isRead: true, isEdited: false),
            Message(id: "m5", chatId: "chat1", senderId: "1", senderName: "Pavel Durov", text: "Let me know what you think. The new message animations are my favorite part", timestamp: Date().addingTimeInterval(-180), isRead: true, isEdited: false),
            Message(id: "m6", chatId: "chat1", senderId: "self", senderName: "You", text: "Will do! Thanks for the heads up 🚀", timestamp: Date().addingTimeInterval(-60), isRead: false, isEdited: false),
        ]

        // Chat 2: Nikolai Durov
        let chat2Messages: [Message] = [
            Message(id: "m10", chatId: "chat2", senderId: "2", senderName: "Nikolai Durov", text: "The new encryption protocol is ready for review", timestamp: Date().addingTimeInterval(-7200), isRead: true, isEdited: false),
            Message(id: "m11", chatId: "chat2", senderId: "self", senderName: "You", text: "Perfect, I'll take a look at the documentation", timestamp: Date().addingTimeInterval(-7100), isRead: true, isEdited: false),
            Message(id: "m12", chatId: "chat2", senderId: "2", senderName: "Nikolai Durov", text: "Great. The performance benchmarks are in the shared folder. We're seeing 3x improvement over the previous version", timestamp: Date().addingTimeInterval(-300), isRead: false, isEdited: false),
        ]

        // Chat 3: Telegram News (channel)
        let chat3Messages: [Message] = [
            Message(id: "m20", chatId: "chat3", senderId: "3", senderName: "Telegram News", text: "Telegram now has 900 million active users! Thank you for being part of this journey 🎉", timestamp: Date().addingTimeInterval(-1800), isRead: true, isEdited: false),
            Message(id: "m21", chatId: "chat3", senderId: "3", senderName: "Telegram News", text: "New feature: Premium users can now translate messages in real-time in any chat", timestamp: Date().addingTimeInterval(-600), isRead: false, isEdited: false),
        ]

        // Chat 4: Saved Messages
        let chat4Messages: [Message] = [
            Message(id: "m30", chatId: "chat4", senderId: "self", senderName: "You", text: "Meeting tomorrow at 10am - don't forget to prepare the slides", timestamp: Date().addingTimeInterval(-86400), isRead: true, isEdited: false),
            Message(id: "m31", chatId: "chat4", senderId: "self", senderName: "You", text: "Wi-Fi password: TG_office_2024", timestamp: Date().addingTimeInterval(-43200), isRead: true, isEdited: false),
            Message(id: "m32", chatId: "chat4", senderId: "self", senderName: "You", text: "https://github.com/nicegram - check this out later", timestamp: Date().addingTimeInterval(-1800), isRead: true, isEdited: false),
        ]

        // Chat 5: Alex Smith
        let chat5Messages: [Message] = [
            Message(id: "m40", chatId: "chat5", senderId: "5", senderName: "Alex Smith", text: "Are we still on for dinner tonight?", timestamp: Date().addingTimeInterval(-10800), isRead: true, isEdited: false),
            Message(id: "m41", chatId: "chat5", senderId: "self", senderName: "You", text: "Yes! 7pm at the Italian place?", timestamp: Date().addingTimeInterval(-10700), isRead: true, isEdited: false),
            Message(id: "m42", chatId: "chat5", senderId: "5", senderName: "Alex Smith", text: "See you there 👍", timestamp: Date().addingTimeInterval(-10600), isRead: true, isEdited: false),
        ]

        // Chat 6: Maria Johnson
        let chat6Messages: [Message] = [
            Message(id: "m50", chatId: "chat6", senderId: "6", senderName: "Maria Johnson", text: "Can you send me the project files?", timestamp: Date().addingTimeInterval(-14400), isRead: true, isEdited: false),
            Message(id: "m51", chatId: "chat6", senderId: "self", senderName: "You", text: "Sure, sending now", timestamp: Date().addingTimeInterval(-14300), isRead: true, isEdited: false),
            Message(id: "m52", chatId: "chat6", senderId: "6", senderName: "Maria Johnson", text: "Got it, thanks! The design looks great btw ✨", timestamp: Date().addingTimeInterval(-14200), isRead: true, isEdited: false),
        ]

        // Chat 7: Ivan Petrov
        let chat7Messages: [Message] = [
            Message(id: "m60", chatId: "chat7", senderId: "self", senderName: "You", text: "Happy birthday! 🎂🎉", timestamp: Date().addingTimeInterval(-172800), isRead: true, isEdited: false),
            Message(id: "m61", chatId: "chat7", senderId: "7", senderName: "Ivan Petrov", text: "Thank you!! Let's celebrate this weekend", timestamp: Date().addingTimeInterval(-172000), isRead: true, isEdited: false),
        ]

        // Chat 8: Elena Volkova
        let chat8Messages: [Message] = [
            Message(id: "m70", chatId: "chat8", senderId: "8", senderName: "Elena Volkova", text: "Did you watch the new episode?", timestamp: Date().addingTimeInterval(-5400), isRead: true, isEdited: false),
            Message(id: "m71", chatId: "chat8", senderId: "self", senderName: "You", text: "No spoilers please!! Watching tonight", timestamp: Date().addingTimeInterval(-5300), isRead: true, isEdited: false),
            Message(id: "m72", chatId: "chat8", senderId: "8", senderName: "Elena Volkova", text: "OK OK 🤐 but you're going to LOVE it", timestamp: Date().addingTimeInterval(-5200), isRead: false, isEdited: false),
        ]

        // Chat 9: Dmitry (voice message style)
        let chat9Messages: [Message] = [
            Message(id: "m80", chatId: "chat9", senderId: "9", senderName: "Dmitry Kozlov", text: "Hey, quick question about the API", timestamp: Date().addingTimeInterval(-21600), isRead: true, isEdited: false),
            Message(id: "m81", chatId: "chat9", senderId: "self", senderName: "You", text: "Sure, what's up?", timestamp: Date().addingTimeInterval(-21500), isRead: true, isEdited: false),
            Message(id: "m82", chatId: "chat9", senderId: "9", senderName: "Dmitry Kozlov", text: "Is there a rate limit on the bot API? Getting 429 errors", timestamp: Date().addingTimeInterval(-21400), isRead: true, isEdited: false),
            Message(id: "m83", chatId: "chat9", senderId: "self", senderName: "You", text: "Yes, 30 messages per second for groups, 1 per second per chat. Use message queuing", timestamp: Date().addingTimeInterval(-21300), isRead: true, isEdited: true),
        ]

        // Chat 10: Work Chat (group)
        let chat10Messages: [Message] = [
            Message(id: "m90", chatId: "chat10", senderId: "6", senderName: "Maria", text: "Standup in 5 minutes!", timestamp: Date().addingTimeInterval(-900), isRead: true, isEdited: false),
            Message(id: "m91", chatId: "chat10", senderId: "5", senderName: "Alex", text: "On my way", timestamp: Date().addingTimeInterval(-840), isRead: true, isEdited: false),
            Message(id: "m92", chatId: "chat10", senderId: "9", senderName: "Dmitry", text: "I'll be 2 min late, finishing a deploy", timestamp: Date().addingTimeInterval(-780), isRead: true, isEdited: false),
            Message(id: "m93", chatId: "chat10", senderId: "8", senderName: "Elena", text: "No worries, we'll wait", timestamp: Date().addingTimeInterval(-720), isRead: false, isEdited: false),
        ]

        // Assign messages
        messages = [
            "chat1": chat1Messages,
            "chat2": chat2Messages,
            "chat3": chat3Messages,
            "chat4": chat4Messages,
            "chat5": chat5Messages,
            "chat6": chat6Messages,
            "chat7": chat7Messages,
            "chat8": chat8Messages,
            "chat9": chat9Messages,
            "chat10": chat10Messages,
        ]

        // Create chats
        chats = [
            Chat(id: "chat1", title: "Pavel Durov", lastMessage: chat1Messages.last, unreadCount: 1, avatarURL: nil, isGroup: false, isPinned: true, isMuted: false, members: [users[0]]),
            Chat(id: "chat10", title: "Work Chat", lastMessage: chat10Messages.last, unreadCount: 3, avatarURL: nil, isGroup: true, isPinned: true, isMuted: false, members: [users[4], users[5], users[7], users[8]]),
            Chat(id: "chat2", title: "Nikolai Durov", lastMessage: chat2Messages.last, unreadCount: 1, avatarURL: nil, isGroup: false, isPinned: false, isMuted: false, members: [users[1]]),
            Chat(id: "chat3", title: "Telegram News", lastMessage: chat3Messages.last, unreadCount: 1, avatarURL: nil, isGroup: true, isPinned: false, isMuted: true, members: [users[2]]),
            Chat(id: "chat8", title: "Elena Volkova", lastMessage: chat8Messages.last, unreadCount: 1, avatarURL: nil, isGroup: false, isPinned: false, isMuted: false, members: [users[7]]),
            Chat(id: "chat4", title: "Saved Messages", lastMessage: chat4Messages.last, unreadCount: 0, avatarURL: nil, isGroup: false, isPinned: false, isMuted: true, members: [users[3]]),
            Chat(id: "chat5", title: "Alex Smith", lastMessage: chat5Messages.last, unreadCount: 0, avatarURL: nil, isGroup: false, isPinned: false, isMuted: false, members: [users[4]]),
            Chat(id: "chat6", title: "Maria Johnson", lastMessage: chat6Messages.last, unreadCount: 0, avatarURL: nil, isGroup: false, isPinned: false, isMuted: false, members: [users[5]]),
            Chat(id: "chat7", title: "Ivan Petrov", lastMessage: chat7Messages.last, unreadCount: 0, avatarURL: nil, isGroup: false, isPinned: false, isMuted: false, members: [users[6]]),
            Chat(id: "chat9", title: "Dmitry Kozlov", lastMessage: chat9Messages.last, unreadCount: 0, avatarURL: nil, isGroup: false, isPinned: false, isMuted: false, members: [users[8]]),
        ]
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
