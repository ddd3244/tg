import Foundation

struct Chat: Identifiable {
    let id: String
    var title: String
    var lastMessage: Message?
    var unreadCount: Int
    var avatarURL: String?
    var isGroup: Bool
    var isPinned: Bool
    var isMuted: Bool
    var members: [User]

    var initials: String {
        String(title.prefix(2)).uppercased()
    }

    var lastMessageTime: String {
        guard let message = lastMessage else { return "" }
        let formatter = DateFormatter()
        let calendar = Calendar.current

        if calendar.isDateInToday(message.timestamp) {
            formatter.dateFormat = "HH:mm"
        } else if calendar.isDateInYesterday(message.timestamp) {
            return "Yesterday"
        } else {
            formatter.dateFormat = "dd.MM.yy"
        }
        return formatter.string(from: message.timestamp)
    }
}
