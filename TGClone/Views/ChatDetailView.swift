import SwiftUI

struct ChatDetailView: View {
    let chat: Chat
    @ObservedObject var chatService: ChatService
    @State private var messageText: String = ""

    var messages: [Message] {
        chatService.messages[chat.id] ?? []
    }

    var body: some View {
        VStack(spacing: 0) {
            // Messages
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: TGColors.Spacing.xs) {
                        // Date badge
                        MonoDateBadge(text: "Today")
                            .padding(.top, TGColors.Spacing.md)
                            .padding(.bottom, TGColors.Spacing.sm)

                        ForEach(messages) { message in
                            MonoBubble(
                                message: message,
                                isOutgoing: message.senderId == "self",
                                isGroup: chat.isGroup
                            )
                            .id(message.id)
                        }
                    }
                    .padding(.horizontal, TGColors.Spacing.md)
                    .padding(.bottom, TGColors.Spacing.sm)
                }
                .background(TGColors.canvasWhite)
                .onChange(of: messages.count) { _ in
                    if let last = messages.last {
                        withAnimation(.easeOut(duration: 0.2)) {
                            proxy.scrollTo(last.id, anchor: .bottom)
                        }
                    }
                }
            }

            // Input bar
            MonoInputBar(text: $messageText, onSend: sendMessage)
        }
        .background(TGColors.canvasWhite)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                VStack(spacing: 1) {
                    Text(chat.title)
                        .font(TGColors.Font.bodyMedium)
                        .foregroundColor(TGColors.textPrimary)
                    if let member = chat.members.first {
                        Text(member.isOnline ? "online" : "last seen recently")
                            .font(TGColors.Font.caption)
                            .foregroundColor(TGColors.midtoneGray)
                    }
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                MonoAvatar(
                    initials: chat.initials,
                    color: TGColors.avatarColor(for: chat.id),
                    size: 28,
                    fontSize: .system(size: 10, weight: .medium)
                )
            }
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

// MARK: - Date Badge
struct MonoDateBadge: View {
    let text: String

    var body: some View {
        Text(text)
            .font(TGColors.Font.caption)
            .foregroundColor(TGColors.midtoneGray)
            .padding(.horizontal, TGColors.Spacing.md)
            .padding(.vertical, TGColors.Spacing.xs)
            .background(
                Capsule()
                    .fill(TGColors.ghostGray)
            )
    }
}

// MARK: - Message Bubble
struct MonoBubble: View {
    let message: Message
    let isOutgoing: Bool
    let isGroup: Bool

    var body: some View {
        HStack(alignment: .bottom, spacing: 0) {
            if isOutgoing { Spacer(minLength: 60) }

            VStack(alignment: isOutgoing ? .trailing : .leading, spacing: 2) {
                // Sender name in groups
                if isGroup && !isOutgoing {
                    Text(message.senderName)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(TGColors.textPrimary)
                        .padding(.horizontal, TGColors.Spacing.md)
                        .padding(.top, TGColors.Spacing.sm)
                }

                // Content
                HStack(alignment: .bottom, spacing: 6) {
                    Text(message.text)
                        .font(TGColors.Font.body)
                        .foregroundColor(TGColors.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)

                    // Time + status
                    HStack(spacing: 3) {
                        Text(message.timeString)
                            .font(.system(size: 11))
                            .foregroundColor(TGColors.midtoneGray)

                        if isOutgoing {
                            Image(systemName: "checkmark")
                                .font(.system(size: 9, weight: .bold))
                                .foregroundColor(message.isRead ? TGColors.deepBlack : TGColors.midtoneGray)
                                .overlay(alignment: .leading) {
                                    if message.isRead {
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 9, weight: .bold))
                                            .foregroundColor(TGColors.deepBlack)
                                            .offset(x: -3)
                                    }
                                }
                        }
                    }
                }
                .padding(.horizontal, TGColors.Spacing.md)
                .padding(.vertical, TGColors.Spacing.sm)
                .background(
                    RoundedRectangle(cornerRadius: TGColors.Radius.card)
                        .fill(isOutgoing ? TGColors.ghostGray : TGColors.canvasWhite)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: TGColors.Radius.card)
                        .stroke(isOutgoing ? Color.clear : TGColors.border, lineWidth: 1)
                )
            }

            if !isOutgoing { Spacer(minLength: 60) }
        }
        .padding(.horizontal, TGColors.Spacing.xs)
        .padding(.vertical, 1)
    }
}

// MARK: - Input Bar
struct MonoInputBar: View {
    @Binding var text: String
    var onSend: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(TGColors.border)
                .frame(height: 1)

            HStack(alignment: .bottom, spacing: TGColors.Spacing.sm) {
                // Attach
                Button(action: {}) {
                    Image(systemName: "plus")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(TGColors.textPrimary)
                        .frame(width: 36, height: 36)
                }

                // Text field
                TextField("Message", text: $text, axis: .vertical)
                    .font(TGColors.Font.body)
                    .lineLimit(1...5)
                    .padding(.horizontal, TGColors.Spacing.md)
                    .padding(.vertical, TGColors.Spacing.sm)
                    .background(
                        RoundedRectangle(cornerRadius: TGColors.Radius.input)
                            .stroke(TGColors.border, lineWidth: 1)
                    )

                // Send / Mic
                if text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    Button(action: {}) {
                        Image(systemName: "mic")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(TGColors.textPrimary)
                            .frame(width: 36, height: 36)
                    }
                    .transition(.scale.combined(with: .opacity))
                } else {
                    Button(action: onSend) {
                        Image(systemName: "arrow.up")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(TGColors.canvasWhite)
                            .frame(width: 32, height: 32)
                            .background(
                                RoundedRectangle(cornerRadius: TGColors.Radius.input)
                                    .fill(TGColors.deepBlack)
                            )
                    }
                    .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(.horizontal, TGColors.Spacing.md)
            .padding(.vertical, TGColors.Spacing.sm)
            .background(TGColors.canvasWhite)
            .animation(.easeInOut(duration: 0.15), value: text.isEmpty)
        }
    }
}
