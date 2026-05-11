import Foundation

struct Message: Identifiable {
    let id: String
    let chatId: String
    let senderId: String
    let senderName: String
    var text: String
    let timestamp: Date
    var isRead: Bool
    var isEdited: Bool
    var replyTo: String?

    enum MessageType {
        case text
        case photo
        case video
        case voice
        case document
        case sticker
    }

    var type: MessageType = .text

    var timeString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: timestamp)
    }
}
