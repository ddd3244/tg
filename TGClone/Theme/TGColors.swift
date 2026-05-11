import SwiftUI

struct TGColors {
    // Telegram brand colors
    static let primary = Color(red: 0.204, green: 0.667, blue: 0.918) // #34AAE8
    static let primaryDark = Color(red: 0.161, green: 0.573, blue: 0.827) // #2992D3
    static let green = Color(red: 0.298, green: 0.784, blue: 0.439) // #4CC870
    static let onlineGreen = Color(red: 0.298, green: 0.784, blue: 0.439)
    
    // Chat bubble colors
    static let outgoingBubble = Color(red: 0.894, green: 0.976, blue: 0.839) // #E4F9D6
    static let incomingBubble = Color.white
    static let outgoingBubbleDark = Color(red: 0.169, green: 0.369, blue: 0.255)
    static let incomingBubbleDark = Color(red: 0.11, green: 0.11, blue: 0.118)
    
    // Background
    static let chatBackground = Color(red: 0.894, green: 0.918, blue: 0.941) // #E4EAEF
    static let chatBackgroundDark = Color(red: 0.071, green: 0.071, blue: 0.078)
    
    // Text
    static let senderName = Color(red: 0.204, green: 0.667, blue: 0.918)
    static let timeText = Color(red: 0.6, green: 0.6, blue: 0.6)
    static let readCheck = Color(red: 0.298, green: 0.784, blue: 0.439)
    
    // Avatar colors like real Telegram
    static let avatarColors: [Color] = [
        Color(red: 0.918, green: 0.365, blue: 0.365), // red
        Color(red: 0.918, green: 0.580, blue: 0.224), // orange
        Color(red: 0.659, green: 0.537, blue: 0.890), // purple
        Color(red: 0.298, green: 0.784, blue: 0.439), // green
        Color(red: 0.204, green: 0.667, blue: 0.918), // blue
        Color(red: 0.949, green: 0.482, blue: 0.612), // pink
        Color(red: 0.224, green: 0.773, blue: 0.757), // teal
    ]
    
    static func avatarColor(for id: String) -> Color {
        let index = abs(id.hashValue) % avatarColors.count
        return avatarColors[index]
    }
}
