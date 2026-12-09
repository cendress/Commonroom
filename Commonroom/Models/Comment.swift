import Foundation

struct Comment: Identifiable, Hashable, Sendable {
    let id: UUID
    let postID: UUID
    let author: UserSummary
    let body: String
    let createdAt: Date
    var likeCount: Int

    var relativeTimestamp: String {
        let seconds = Int(Date().timeIntervalSince(createdAt))
        if seconds < 60 {
            return "just now"
        } else if seconds < 3600 {
            return "\(seconds / 60)m ago"
        } else if seconds < 86400 {
            return "\(seconds / 3600)h ago"
        } else {
            return "\(seconds / 86400)d ago"
        }
    }
}
