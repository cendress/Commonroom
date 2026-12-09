import SwiftUI

enum CommonroomTheme {
    static let cardCornerRadius: CGFloat = 16
    static let pillCornerRadius: CGFloat = 10
    static let cardPadding: CGFloat = 16
    static let sectionSpacing: CGFloat = 16

    static let groupedBackground = Color(.systemGroupedBackground)
    static let cardBackground = Color(.secondarySystemGroupedBackground)
    static let subtleSurface = Color(.tertiarySystemGroupedBackground)
    static let separator = Color(.separator)
}

extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)

        let r, g, b: Double
        if cleaned.count == 6 {
            r = Double((value >> 16) & 0xFF) / 255.0
            g = Double((value >> 8) & 0xFF) / 255.0
            b = Double(value & 0xFF) / 255.0
        } else {
            r = 0.31
            g = 0.27
            b = 0.90
        }
        self.init(.sRGB, red: r, green: g, blue: b, opacity: 1.0)
    }
}
