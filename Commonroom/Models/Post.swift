import Foundation

enum PostAttachment: Hashable, Sendable {
    case visualCard(VisualCardAttachment)
    case linkPreview(LinkPreviewAttachment)
    case checklist(ChecklistAttachment)
}

struct VisualCardAttachment: Hashable, Sendable {
    let title: String
    let caption: String
    let symbolName: String
    let startHex: String
    let endHex: String
}

struct LinkPreviewAttachment: Hashable, Sendable {
    let title: String
    let domain: String
    let summary: String
    let symbolName: String
}

struct ChecklistAttachment: Hashable, Sendable {
    let heading: String
    let items: [String]
}

struct Post: Identifiable, Hashable, Sendable {
    let id: UUID
    let author: UserSummary
    let community: CommunitySummary
    let title: String?
    let body: String
    let tags: [String]
    let createdAt: Date
    var likeCount: Int
    var commentCount: Int
    var isLiked: Bool
    var isBookmarked: Bool
    let attachment: PostAttachment?

    var relativeTimestamp: String {
        let seconds = Int(Date().timeIntervalSince(createdAt))
        if seconds < 60 {
            return "just now"
        } else if seconds < 3600 {
            return "\(seconds / 60)m"
        } else if seconds < 86400 {
            return "\(seconds / 3600)h"
        } else {
            return "\(seconds / 86400)d"
        }
    }
}
