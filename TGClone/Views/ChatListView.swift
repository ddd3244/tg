import SwiftUI

struct ChatListView: View {
    @StateObject private var chatService = ChatService()
    @State private var searchText: String = ""
    @State private var showNewMessage: Bool = false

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
                VStack(spacing: 0) {
                    // Search bar
                    HStack(spacing: TGColors.Spacing.sm) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(TGColors.midtoneGray)

                        TextField("Search", text: $searchText)
                            .font(TGColors.Font.body)
                    }
                    .padding(.horizontal, TGColors.Spacing.md)
                    .padding(.vertical, TGColors.Spacing.sm)
                    .background(
                        RoundedRectangle(cornerRadius: TGColors.Radius.input)
                            .stroke(TGColors.border, lineWidth: 1)
                    )
                    .padding(.horizontal, TGColors.Spacing.lg)
                    .padding(.vertical, TGColors.Spacing.sm)

                    // Chat list
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            if !pinnedChats.isEmpty {
                                ForEach(pinnedChats) { chat in
                                    NavigationLink(destination: ChatDetailView(chat: chat, chatService: chatService)) {
                                        MonoChatRow(chat: chat)
                                    }
                                    .buttonStyle(.plain)
                                }

                                Rectangle()
                                    .fill(TGColors.border)
                                    .frame(height: 1)
                                    .padding(.horizontal, TGColors.Spacing.lg)
                                    .padding(.vertical, TGColors.Spacing.xs)
                            }

                            ForEach(regularChats) { chat in
                                NavigationLink(destination: ChatDetailView(chat: chat, chatService: chatService)) {
                                    MonoChatRow(chat: chat)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .background(TGColors.canvasWhite)

                // FAB - Compose
                Button(action: { showNewMessage = true }) {
                    Image(systemName: "plus")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(TGColors.canvasWhite)
                        .frame(width: 52, height: 52)
                        .background(
                            RoundedRectangle(cornerRadius: TGColors.Radius.card)
                                .fill(TGColors.deepBlack)
                        )
                }
                .padding(.trailing, TGColors.Spacing.lg)
                .padding(.bottom, TGColors.Spacing.lg)
            }
            .navigationTitle("Messages")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "ellipsis")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(TGColors.textPrimary)
                    }
                }
            }
        }
    }
}

// MARK: - Chat Row
struct MonoChatRow: View {
    let chat: Chat

    var body: some View {
        HStack(spacing: TGColors.Spacing.md) {
            // Avatar
            MonoAvatar(
                initials: chat.initials,
                color: TGColors.avatarColor(for: chat.id),
                size: 48
            )

            VStack(alignment: .leading, spacing: 3) {
                // Top row
                HStack(alignment: .center) {
                    Text(chat.title)
                        .font(TGColors.Font.bodyMedium)
                        .foregroundColor(TGColors.textPrimary)
                        .lineLimit(1)

                    if chat.isMuted {
                        Image(systemName: "speaker.slash")
                            .font(.system(size: 10))
                            .foregroundColor(TGColors.midtoneGray)
                    }

                    Spacer()

                    // Time
                    Text(chat.lastMessageTime)
                        .font(TGColors.Font.caption)
                        .foregroundColor(TGColors.midtoneGray)
                }

                // Bottom row
                HStack(alignment: .top) {
                    Text(chat.lastMessage?.text ?? "")
                        .font(TGColors.Font.body)
                        .foregroundColor(TGColors.midtoneGray)
                        .lineLimit(2)

                    Spacer(minLength: TGColors.Spacing.sm)

                    if chat.unreadCount > 0 {
                        Text("\(chat.unreadCount)")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(TGColors.canvasWhite)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 2)
                            .background(
                                Capsule()
                                    .fill(TGColors.deepBlack)
                            )
                    } else if chat.isPinned {
                        Image(systemName: "pin.fill")
                            .font(.system(size: 10))
                            .foregroundColor(TGColors.midtoneGray)
                            .rotationEffect(.degrees(45))
                    }
                }
            }
        }
        .padding(.horizontal, TGColors.Spacing.lg)
        .padding(.vertical, TGColors.Spacing.md)
    }
}

// MARK: - Monochromatic Avatar
struct MonoAvatar: View {
    let initials: String
    let color: Color
    var size: CGFloat = 48
    var isOnline: Bool = false
    var fontSize: SwiftUI.Font = .system(size: 16, weight: .medium)

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.28)
                .fill(color)
                .frame(width: size, height: size)

            Text(initials)
                .font(fontSize)
                .foregroundColor(TGColors.canvasWhite)
        }
        .overlay(alignment: .bottomTrailing) {
            if isOnline {
                Circle()
                    .fill(TGColors.deepBlack)
                    .frame(width: 10, height: 10)
                    .overlay(
                        Circle()
                            .stroke(TGColors.canvasWhite, lineWidth: 2)
                    )
                    .offset(x: 2, y: 2)
            }
        }
    }
}
