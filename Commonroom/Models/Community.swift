import Foundation

enum CommunityCategory: String, CaseIterable, Identifiable, Hashable, Sendable {
    case all = "All"
    case creative = "Creative"
    case techAndCraft = "Tech & Craft"
    case outdoors = "Outdoors"
    case foodAndDrink = "Food & Drink"
    case booksAndCulture = "Books & Culture"
    case musicAndAudio = "Music & Audio"

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .all: return "sparkles"
        case .creative: return "paintpalette.fill"
        case .techAndCraft: return "hammer.fill"
        case .outdoors: return "figure.hiking"
        case .foodAndDrink: return "cup.and.saucer.fill"
        case .booksAndCulture: return "books.vertical.fill"
        case .musicAndAudio: return "waveform"
        }
    }
}

struct Community: Identifiable, Hashable, Sendable {
    let id: UUID
    let name: String
    let slug: String
    let tagline: String
    let description: String
    let category: CommunityCategory
    let iconName: String
    let accentHex: String
    var memberCount: Int
    var isJoined: Bool
    let isFeatured: Bool
    let guidelines: [String]
    let tags: [String]

    var summary: CommunitySummary {
        CommunitySummary(
            id: id,
            name: name,
            slug: slug,
            iconName: iconName,
            accentHex: accentHex,
            category: category
        )
    }

    var formattedMemberCount: String {
        if memberCount >= 1000 {
            let value = Double(memberCount) / 1000.0
            return String(format: "%.1fk", value)
        }
        return "\(memberCount)"
    }
}

struct CommunitySummary: Identifiable, Hashable, Sendable {
    let id: UUID
    let name: String
    let slug: String
    let iconName: String
    let accentHex: String
    let category: CommunityCategory
}
