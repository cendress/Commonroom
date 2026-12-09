import Foundation

enum FeedServiceError: LocalizedError, Sendable {
    case networkTimeout
    case serverUnavailable
    case invalidCursor

    var errorDescription: String? {
        switch self {
        case .networkTimeout:
            return "The feed request timed out. Check your connection and try again."
        case .serverUnavailable:
            return "Commonroom servers are temporarily unavailable (503)."
        case .invalidCursor:
            return "Could not load the next page because the feed cursor expired."
        }
    }
}

protocol FeedServiceProtocol {
    func fetchInitialFeed(scope: FeedScope) async throws -> FeedPage
    func refreshFeed(scope: FeedScope) async throws -> FeedPage
    func fetchNextPage(cursor: String, scope: FeedScope) async throws -> FeedPage
    func toggleLike(postID: UUID) async throws -> Post
    func fetchComments(for postID: UUID) async throws -> [Comment]
    func addComment(body: String, to postID: UUID) async throws -> Comment
    func fetchPosts(forCommunityID communityID: UUID) async throws -> [Post]
}
