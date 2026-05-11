import SwiftUI

/// Monochromatic architectural blueprint design system
/// Precise, functional forms on a stark, bright canvas
struct TGColors {
    // MARK: - Core Palette
    static let canvasWhite = Color(hex: "#ffffff")
    static let ghostGray = Color(hex: "#f2f2f2")
    static let subtleAsh = Color(hex: "#e5e5e5")
    static let midtoneGray = Color(hex: "#737373")
    static let richBlack = Color(hex: "#0a0a0a")
    static let deepBlack = Color(hex: "#000000")
    static let calloutRed = Color(hex: "#c22b10")
    static let successGreen = Color(hex: "#10c22b")

    // MARK: - Semantic Aliases
    static let textPrimary = richBlack
    static let textMuted = midtoneGray
    static let background = canvasWhite
    static let ctaBackground = deepBlack
    static let border = subtleAsh
    static let surface = canvasWhite
    static let surfaceSecondary = ghostGray

    // MARK: - Chat Bubbles (monochromatic)
    static let outgoingBubble = ghostGray
    static let incomingBubble = canvasWhite
    static let outgoingText = richBlack
    static let incomingText = richBlack

    // MARK: - Spacing
    struct Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 20
        static let xxl: CGFloat = 24
        static let xxxl: CGFloat = 32
        static let huge: CGFloat = 40
        static let section: CGFloat = 83
    }

    // MARK: - Radius
    struct Radius {
        static let `default`: CGFloat = 10
        static let input: CGFloat = 10
        static let button: CGFloat = 10
        static let card: CGFloat = 14
        static let badge: CGFloat = 26
        static let pill: CGFloat = 9999
    }

    // MARK: - Typography helpers
    struct Font {
        static let caption: SwiftUI.Font = .system(size: 12, weight: .regular)
        static let body: SwiftUI.Font = .system(size: 14, weight: .regular)
        static let bodyMedium: SwiftUI.Font = .system(size: 14, weight: .medium)
        static let bodySemibold: SwiftUI.Font = .system(size: 14, weight: .semibold)
        static let heading: SwiftUI.Font = .system(size: 18, weight: .semibold)
        static let headingMedium: SwiftUI.Font = .system(size: 18, weight: .medium)
        static let subheading: SwiftUI.Font = .system(size: 16, weight: .medium)
        static let display: SwiftUI.Font = .system(size: 48, weight: .semibold)
        static let mono: SwiftUI.Font = .system(size: 14, weight: .regular, design: .monospaced)
    }

    // MARK: - Avatar colors (monochromatic grayscale)
    static let avatarColors: [Color] = [
        Color(hex: "#0a0a0a"),
        Color(hex: "#262626"),
        Color(hex: "#404040"),
        Color(hex: "#525252"),
        Color(hex: "#6b6b6b"),
        Color(hex: "#7a7a7a"),
        Color(hex: "#8a8a8a"),
    ]

    static func avatarColor(for id: String) -> Color {
        let index = abs(id.hashValue) % avatarColors.count
        return avatarColors[index]
    }
}

// MARK: - Color Hex Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = ((int >> 24) & 0xFF, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
