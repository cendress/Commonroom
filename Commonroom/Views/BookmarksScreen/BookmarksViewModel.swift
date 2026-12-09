import Foundation
import Observation

@Observable
final class BookmarksViewModel {
    var bookmarkedPosts: [Post] = []
    var selectedCommunityID: UUID?
    var searchQuery: String = ""
    var isLoading = false

    private let bookmarkService: BookmarkServiceProtocol
    private let feedService: FeedServiceProtocol

    init(
        bookmarkService: BookmarkServiceProtocol,
        feedService: FeedServiceProtocol
    ) {
        self.bookmarkService = bookmarkService
        self.feedService = feedService
    }

    var availableCommunities: [CommunitySummary] {
        var seen = Set<UUID>()
        var result: [CommunitySummary] = []
        for post in bookmarkedPosts where seen.insert(post.community.id).inserted {
            result.append(post.community)
        }
        return result
    }

    var filteredPosts: [Post] {
        let query = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        return bookmarkedPosts.filter { post in
            let matchesCommunity = selectedCommunityID == nil || post.community.id == selectedCommunityID
            let matchesQuery: Bool
            if query.isEmpty {
                matchesQuery = true
            } else {
                matchesQuery = (post.title?.lowercased().contains(query) ?? false)
                    || post.body.lowercased().contains(query)
                    || post.community.name.lowercased().contains(query)
                    || post.tags.contains { $0.lowercased().contains(query) }
            }
            return matchesCommunity && matchesQuery
        }
    }

    func loadBookmarks() async {
        isLoading = true
        bookmarkedPosts = (try? await bookmarkService.fetchBookmarkedPosts()) ?? []
        if let selectedID = selectedCommunityID,
           !bookmarkedPosts.contains(where: { $0.community.id == selectedID }) {
            selectedCommunityID = nil
        }
        isLoading = false
    }

    func removeBookmark(for post: Post) async {
        _ = try? await bookmarkService.toggleBookmark(postID: post.id)
        bookmarkedPosts.removeAll { $0.id == post.id }
    }

    func toggleLike(for post: Post) async {
        if let updated = try? await feedService.toggleLike(postID: post.id),
           let index = bookmarkedPosts.firstIndex(where: { $0.id == updated.id }) {
            bookmarkedPosts[index] = updated
        }
    }
}
