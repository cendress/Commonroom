import Foundation

final class MockBookmarkService: BookmarkServiceProtocol {
    private let store: MockDataStore

    init(store: MockDataStore) {
        self.store = store
    }

    func fetchBookmarkedPosts() async throws -> [Post] {
        try await Task.sleep(for: .milliseconds(150))
        return store.posts.filter(\.isBookmarked)
    }

    func toggleBookmark(postID: UUID) async throws -> Bool {
        try await Task.sleep(for: .milliseconds(100))
        guard let index = store.posts.firstIndex(where: { $0.id == postID }) else {
            throw FeedServiceError.serverUnavailable
        }
        store.posts[index].isBookmarked.toggle()
        return store.posts[index].isBookmarked
    }
}
