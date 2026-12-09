import Foundation

protocol BookmarkServiceProtocol {
    func fetchBookmarkedPosts() async throws -> [Post]
    func toggleBookmark(postID: UUID) async throws -> Bool
}
