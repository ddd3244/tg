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
            $0.title.localizedCaseInsensitiveContains(searchText)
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
            List {
                if !pinnedChats.isEmpty {
                    Section {
                        ForEach(pinnedChats) { chat in
                            NavigationLink(destination: ChatDetailView(chat: chat, chatService: chatService)) {
                                ChatRowView(chat: chat)
                            }
                        }
                    }
                }

                Section {
                    ForEach(regularChats) { chat in
                        NavigationLink(destination: ChatDetailView(chat: chat, chatService: chatService)) {
                            ChatRowView(chat: chat)
                        }
                    }
                }
            }
            .listStyle(.plain)
            .searchable(text: $searchText, prompt: "Search")
            .navigationTitle("Chats")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Edit") {}
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showNewMessage = true }) {
                        Image(systemName: "square.and.pencil")
                    }
                }
            }
        }
    }
}

struct ChatRowView: View {
    let chat: Chat

    var body: some View {
        HStack(spacing: 12) {
            // Avatar
            ZStack {
                Circle()
                    .fill(avatarColor)
                    .frame(width: 54, height: 54)
                Text(chat.initials)
                    .font(.headline)
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    // Chat title
                    HStack(spacing: 4) {
                        if chat.isMuted {
                            Image(systemName: "speaker.slash.fill")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                        Text(chat.title)
                            .font(.headline)
                            .lineLimit(1)
                    }

                    Spacer()

                    // Time
                    Text(chat.lastMessageTime)
                        .font(.caption)
                        .foregroundColor(chat.unreadCount > 0 ? .blue : .secondary)
                }

                HStack {
                    // Last message preview
                    Text(chat.lastMessage?.text ?? "")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)

                    Spacer()

                    // Unread badge
                    if chat.unreadCount > 0 {
                        Text("\(chat.unreadCount)")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(chat.isMuted ? Color.gray : Color.blue)
                            .clipShape(Capsule())
                    }

                    // Pin indicator
                    if chat.isPinned {
                        Image(systemName: "pin.fill")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }

    private var avatarColor: Color {
        let colors: [Color] = [.blue, .green, .orange, .purple, .pink, .red, .cyan]
        let index = abs(chat.id.hashValue) % colors.count
        return colors[index]
    }
}
