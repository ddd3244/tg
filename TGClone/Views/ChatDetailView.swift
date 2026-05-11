import SwiftUI

struct ChatDetailView: View {
    let chat: Chat
    @ObservedObject var chatService: ChatService
    @State private var messageText: String = ""
    @Environment(\.colorScheme) var colorScheme

    var messages: [Message] {
        chatService.messages[chat.id] ?? []
    }

    var body: some View {
        VStack(spacing: 0) {
            // Messages area with chat wallpaper
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 2) {
                        // Date header
                        TGDateBadge(text: "Today")
                            .padding(.top, 8)
                            .padding(.bottom, 4)

                        ForEach(messages) { message in
                            TGMessageBubble(
                                message: message,
                                isFromCurrentUser: message.senderId == "self",
                                isGroup: chat.isGroup,
                                colorScheme: colorScheme
                            )
                            .id(message.id)
                        }
                    }
                    .padding(.horizontal, 8)
                    .padding(.bottom, 8)
                }
                .background(chatBackground)
                .onChange(of: messages.count) { _ in
                    if let lastMessage = messages.last {
                        withAnimation(.easeOut(duration: 0.2)) {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }

            // Input bar - Telegram style
            TGInputBar(
                text: $messageText,
                onSend: sendMessage
            )
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                TGChatNavTitle(chat: chat)
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                TGAvatar(
                    initials: chat.initials,
                    color: TGColors.avatarColor(for: chat.id),
                    size: 32,
                    isOnline: chat.members.first?.isOnline ?? false,
                    fontSize: .system(size: 12, weight: .medium)
                )
            }
        }
    }

    private var chatBackground: some View {
        ZStack {
            // Telegram default wallpaper color
            (colorScheme == .dark ? TGColors.chatBackgroundDark : TGColors.chatBackground)
                .ignoresSafeArea()

            // Subtle pattern overlay
            GeometryReader { geo in
                Canvas { context, size in
                    let patternSize: CGFloat = 40
                    let cols = Int(size.width / patternSize) + 1
                    let rows = Int(size.height / patternSize) + 1

                    for row in 0..<rows {
                        for col in 0..<cols {
                            let x = CGFloat(col) * patternSize + (row % 2 == 0 ? 0 : patternSize / 2)
                            let y = CGFloat(row) * patternSize

                            let shape = Path(ellipseIn: CGRect(x: x, y: y, width: 3, height: 3))
                            context.fill(shape, with: .color(.primary.opacity(0.02)))
                        }
                    }
                }
            }
            .ignoresSafeArea()
        }
    }

    private func sendMessage() {
        guard !messageText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        chatService.sendMessage(
            chatId: chat.id,
            text: messageText,
            senderId: "self",
            senderName: "You"
        )
        messageText = ""
    }
}

// MARK: - Chat Navigation Title
struct TGChatNavTitle: View {
    let chat: Chat

    var body: some View {
        VStack(spacing: 1) {
            Text(chat.title)
                .font(.system(size: 16, weight: .semibold))
                .lineLimit(1)

            if let member = chat.members.first {
                Text(member.isOnline ? "online" : "last seen recently")
                    .font(.system(size: 12))
                    .foregroundColor(member.isOnline ? TGColors.onlineGreen : .secondary)
            }
        }
    }
}

// MARK: - Date Badge
struct TGDateBadge: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 13, weight: .medium))
            .foregroundColor(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(
                Capsule()
                    .fill(Color.black.opacity(0.25))
            )
    }
}

// MARK: - Message Bubble (Telegram-style)
struct TGMessageBubble: View {
    let message: Message
    let isFromCurrentUser: Bool
    let isGroup: Bool
    let colorScheme: ColorScheme

    var body: some View {
        HStack(alignment: .bottom, spacing: 0) {
            if isFromCurrentUser {
                Spacer(minLength: 50)
            }

            VStack(alignment: isFromCurrentUser ? .trailing : .leading, spacing: 0) {
                // Sender name for groups
                if isGroup && !isFromCurrentUser {
                    Text(message.senderName)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(TGColors.avatarColor(for: message.senderId))
                        .padding(.horizontal, 12)
                        .padding(.top, 6)
                        .padding(.bottom, 2)
                }

                // Message content
                HStack(alignment: .bottom, spacing: 4) {
                    Text(message.text)
                        .font(.system(size: 16))
                        .foregroundColor(bubbleTextColor)
                        .fixedSize(horizontal: false, vertical: true)

                    // Time + read status
                    HStack(spacing: 2) {
                        if message.isEdited {
                            Text("edited")
                                .font(.system(size: 11))
                                .foregroundColor(timeColor)
                        }

                        Text(message.timeString)
                            .font(.system(size: 11))
                            .foregroundColor(timeColor)

                        if isFromCurrentUser {
                            Image(systemName: message.isRead ? "checkmark" : "checkmark")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(isFromCurrentUser ? readCheckColor : .clear)
                                .overlay(alignment: .leading) {
                                    if message.isRead {
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 11, weight: .bold))
                                            .foregroundColor(readCheckColor)
                                            .offset(x: -4)
                                    }
                                }
                        }
                    }
                }
                .padding(.horizontal, 12)
                .padding(.top, (isGroup && !isFromCurrentUser) ? 0 : 8)
                .padding(.bottom, 6)
            }
            .background(bubbleBackground)
            .clipShape(TGBubbleShape(isFromCurrentUser: isFromCurrentUser))

            if !isFromCurrentUser {
                Spacer(minLength: 50)
            }
        }
        .padding(.horizontal, 4)
        .padding(.vertical, 1)
    }

    private var bubbleBackground: Color {
        if isFromCurrentUser {
            return colorScheme == .dark ? TGColors.outgoingBubbleDark : TGColors.outgoingBubble
        } else {
            return colorScheme == .dark ? TGColors.incomingBubbleDark : TGColors.incomingBubble
        }
    }

    private var bubbleTextColor: Color {
        return .primary
    }

    private var timeColor: Color {
        if isFromCurrentUser {
            return colorScheme == .dark ? Color.white.opacity(0.5) : Color(red: 0.4, green: 0.6, blue: 0.4)
        }
        return Color(.tertiaryLabel)
    }

    private var readCheckColor: Color {
        return colorScheme == .dark ? TGColors.onlineGreen : Color(red: 0.3, green: 0.65, blue: 0.35)
    }
}

// MARK: - Bubble Shape with tail
struct TGBubbleShape: Shape {
    let isFromCurrentUser: Bool

    func path(in rect: CGRect) -> Path {
        let radius: CGFloat = 16
        let tailSize: CGFloat = 6

        var path = Path()

        if isFromCurrentUser {
            // Outgoing bubble - tail on bottom-right
            path.move(to: CGPoint(x: rect.minX + radius, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX - radius, y: rect.minY))
            path.addArc(center: CGPoint(x: rect.maxX - radius, y: rect.minY + radius),
                       radius: radius, startAngle: .degrees(-90), endAngle: .degrees(0), clockwise: false)
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - radius))
            // Tail
            path.addArc(center: CGPoint(x: rect.maxX - radius, y: rect.maxY - radius),
                       radius: radius, startAngle: .degrees(0), endAngle: .degrees(45), clockwise: false)
            path.addQuadCurve(to: CGPoint(x: rect.maxX + tailSize, y: rect.maxY),
                             control: CGPoint(x: rect.maxX, y: rect.maxY))
            path.addQuadCurve(to: CGPoint(x: rect.maxX - radius, y: rect.maxY),
                             control: CGPoint(x: rect.maxX - 2, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX + radius, y: rect.maxY))
            path.addArc(center: CGPoint(x: rect.minX + radius, y: rect.maxY - radius),
                       radius: radius, startAngle: .degrees(90), endAngle: .degrees(180), clockwise: false)
            path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + radius))
            path.addArc(center: CGPoint(x: rect.minX + radius, y: rect.minY + radius),
                       radius: radius, startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
        } else {
            // Incoming bubble - tail on bottom-left
            path.move(to: CGPoint(x: rect.minX + radius, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.maxX - radius, y: rect.minY))
            path.addArc(center: CGPoint(x: rect.maxX - radius, y: rect.minY + radius),
                       radius: radius, startAngle: .degrees(-90), endAngle: .degrees(0), clockwise: false)
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - radius))
            path.addArc(center: CGPoint(x: rect.maxX - radius, y: rect.maxY - radius),
                       radius: radius, startAngle: .degrees(0), endAngle: .degrees(90), clockwise: false)
            path.addLine(to: CGPoint(x: rect.minX + radius, y: rect.maxY))
            // Tail
            path.addQuadCurve(to: CGPoint(x: rect.minX - tailSize, y: rect.maxY),
                             control: CGPoint(x: rect.minX + 2, y: rect.maxY))
            path.addQuadCurve(to: CGPoint(x: rect.minX, y: rect.maxY - radius),
                             control: CGPoint(x: rect.minX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + radius))
            path.addArc(center: CGPoint(x: rect.minX + radius, y: rect.minY + radius),
                       radius: radius, startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
        }

        path.closeSubpath()
        return path
    }
}

// MARK: - Input Bar
struct TGInputBar: View {
    @Binding var text: String
    var onSend: () -> Void
    @State private var textEditorHeight: CGFloat = 36

    var body: some View {
        VStack(spacing: 0) {
            Divider()

            HStack(alignment: .bottom, spacing: 8) {
                // Attach button
                Button(action: {}) {
                    Image(systemName: "paperclip")
                        .font(.system(size: 22))
                        .foregroundColor(Color(.systemGray))
                        .rotationEffect(.degrees(-45))
                }
                .frame(width: 36, height: 36)

                // Text input
                HStack(alignment: .bottom, spacing: 4) {
                    TextField("Message", text: $text, axis: .vertical)
                        .font(.system(size: 16))
                        .lineLimit(1...6)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 8)

                    // Emoji button inside field
                    Button(action: {}) {
                        Image(systemName: "face.smiling")
                            .font(.system(size: 22))
                            .foregroundColor(Color(.systemGray))
                    }
                    .padding(.trailing, 8)
                    .padding(.bottom, 6)
                }
                .background(
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color(.systemGray6))
                )

                // Send / Voice button
                if text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    Button(action: {}) {
                        Image(systemName: "mic.fill")
                            .font(.system(size: 20))
                            .foregroundColor(TGColors.primary)
                    }
                    .frame(width: 36, height: 36)
                    .transition(.scale.combined(with: .opacity))
                } else {
                    Button(action: onSend) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(TGColors.primary)
                    }
                    .frame(width: 36, height: 36)
                    .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 6)
            .background(Color(.systemBackground))
            .animation(.easeInOut(duration: 0.15), value: text.isEmpty)
        }
    }
}
