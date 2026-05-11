import SwiftUI

struct ChatListView: View {
    @StateObject private var chatService = ChatService()
    @State private var searchText: String = ""
    @State private var showNewMessage: Bool = false
    @State private var isEditing: Bool = false

    var filteredChats: [Chat] {
        if searchText.isEmpty {
            return chatService.chats
        }
        return chatService.chats.filter {
            $0.title.localizedCaseInsensitiveContains(searchText) ||
            ($0.lastMessage?.text.localizedCaseInsensitiveContains(searchText) ?? false)
        }
    }

    var pinnedChats: [Chat] {
        filteredChats.filter { $0.isPinned }
    }

    var regularChats: [Chat] {
        filteredChats.filter { !$0.isPinned }
    }

    var body: some View {
        NavigationView {
            ZStack(alignment: .bottomTrailing) {
                List {
                    if !pinnedChats.isEmpty {
                        Section {
                            ForEach(pinnedChats) { chat in
                                NavigationLink(destination: ChatDetailView(chat: chat, chatService: chatService)) {
                                    TGChatRow(chat: chat)
                                }
                                .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                                .listRowSeparatorTint(Color(.separator).opacity(0.5))
                            }
                        }
                    }

                    Section {
                        ForEach(regularChats) { chat in
                            NavigationLink(destination: ChatDetailView(chat: chat, chatService: chatService)) {
                                TGChatRow(chat: chat)
                            }
                            .listRowInsets(EdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16))
                            .listRowSeparatorTint(Color(.separator).opacity(0.5))
                        }
                    }
                }
                .listStyle(.plain)
                .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search")

                // Floating compose button (Telegram style)
                Button(action: { showNewMessage = true }) {
                    Image(systemName: "pencil")
                        .font(.system(size: 22, weight: .medium))
                        .foregroundColor(.white)
                        .frame(width: 56, height: 56)
                        .background(
                            Circle()
                                .fill(TGColors.primary)
                                .shadow(color: TGColors.primary.opacity(0.4), radius: 8, x: 0, y: 4)
                        )
                }
                .padding(.trailing, 16)
                .padding(.bottom, 16)
            }
            .navigationTitle("Chats")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(isEditing ? "Done" : "Edit") {
                        isEditing.toggle()
                    }
                    .foregroundColor(TGColors.primary)
                }
            }
        }
    }
}

struct TGChatRow: View {
    let chat: Chat

    var body: some View {
        HStack(spacing: 12) {
            // Avatar - Telegram style
            TGAvatar(
                initials: chat.initials,
                color: TGColors.avatarColor(for: chat.id),
                size: 58,
                isOnline: chat.members.first?.isOnline ?? false
            )

            VStack(alignment: .leading, spacing: 3) {
                // Top row: name + time
                HStack(alignment: .center, spacing: 4) {
                    // Chat icon for groups/channels
                    if chat.isGroup {
                        Image(systemName: "person.2.fill")
                            .font(.system(size: 11))
                            .foregroundColor(.secondary)
                    }

                    Text(chat.title)
                        .font(.system(size: 16, weight: .semibold))
                        .lineLimit(1)

                    if chat.isMuted {
                        Image(systemName: "speaker.slash.fill")
                            .font(.system(size: 10))
                            .foregroundColor(Color(.tertiaryLabel))
                    }

                    Spacer()

                    // Delivery status + time
                    HStack(spacing: 2) {
                        if let msg = chat.lastMessage, msg.senderId == "self" {
                            Image(systemName: msg.isRead ? "checkmark.circle.fill" : "checkmark.circle")
                                .font(.system(size: 12))
                                .foregroundColor(msg.isRead ? TGColors.primary : Color(.tertiaryLabel))
                        }

                        Text(chat.lastMessageTime)
                            .font(.system(size: 13))
                            .foregroundColor(chat.unreadCount > 0 ? TGColors.primary : Color(.tertiaryLabel))
                    }
                }

                // Bottom row: message preview + badge
                HStack(alignment: .top, spacing: 4) {
                    VStack(alignment: .leading, spacing: 0) {
                        if chat.isGroup, let msg = chat.lastMessage, msg.senderId != "self" {
                            Text("\(msg.senderName): ")
                                .font(.system(size: 15))
                                .foregroundColor(TGColors.senderName)
                            +
                            Text(msg.text)
                                .font(.system(size: 15))
                                .foregroundColor(Color(.secondaryLabel))
                        } else {
                            Text(chat.lastMessage?.text ?? "")
                                .font(.system(size: 15))
                                .foregroundColor(Color(.secondaryLabel))
                        }
                    }
                    .lineLimit(2)

                    Spacer(minLength: 4)

                    // Badge / Pin
                    if chat.unreadCount > 0 {
                        Text("\(chat.unreadCount)")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(
                                Capsule()
                                    .fill(chat.isMuted ? Color(.systemGray3) : TGColors.primary)
                            )
                    } else if chat.isPinned {
                        Image(systemName: "pin.fill")
                            .font(.system(size: 12))
                            .foregroundColor(Color(.tertiaryLabel))
                            .rotationEffect(.degrees(45))
                    }
                }
            }
        }
        .padding(.vertical, 8)
    }
}

struct TGAvatar: View {
    let initials: String
    let color: Color
    var size: CGFloat = 50
    var isOnline: Bool = false
    var fontSize: Font = .system(size: 20, weight: .medium)

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [color.opacity(0.85), color]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size, height: size)

            Text(initials)
                .font(fontSize)
                .foregroundColor(.white)
        }
        .overlay(alignment: .bottomTrailing) {
            if isOnline {
                Circle()
                    .fill(TGColors.onlineGreen)
                    .frame(width: size * 0.22, height: size * 0.22)
                    .overlay(
                        Circle()
                            .stroke(Color(.systemBackground), lineWidth: 2)
                    )
                    .offset(x: 1, y: 1)
            }
        }
    }
}
