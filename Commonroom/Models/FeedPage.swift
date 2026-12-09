import Foundation

enum FeedScope: String, CaseIterable, Identifiable, Hashable, Sendable {
    case forYou = "For You"
    case joined = "My Rooms"

    var id: String { rawValue }
}

struct FeedPage: Sendable {
    let posts: [Post]
    let nextCursor: String?
    let hasMore: Bool
    let pageNumber: Int
}
