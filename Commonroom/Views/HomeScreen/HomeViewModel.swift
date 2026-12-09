import Foundation
import Observation

@Observable
final class HomeViewModel {
    var posts: [Post] = []
    var selectedScope: FeedScope = .forYou
    var isLoadingInitial = false
    var isRefreshing = false
    var isLoadingMore = false
    var errorMessage: String?
    var hasMorePages = true

    private var nextCursor: String?

    private let feedService: FeedServiceProtocol
    private let bookmarkService: BookmarkServiceProtocol
    let simulationSettings: FeedSimulationSettings

    init(
        feedService: FeedServiceProtocol,
        bookmarkService: BookmarkServiceProtocol,
        simulationSettings: FeedSimulationSettings
    ) {
        self.feedService = feedService
        self.bookmarkService = bookmarkService
        self.simulationSettings = simulationSettings
    }

    func loadInitialIfNeeded() async {
        guard posts.isEmpty && !isLoadingInitial else { return }
        await loadInitialFeed()
    }

    func loadInitialFeed() async {
        isLoadingInitial = true
        errorMessage = nil

        do {
            let page = try await feedService.fetchInitialFeed(scope: selectedScope)
            posts = page.posts
            nextCursor = page.nextCursor
            hasMorePages = page.hasMore
            isLoadingInitial = false
        } catch {
            errorMessage = error.localizedDescription
            isLoadingInitial = false
        }
    }

    func selectScope(_ scope: FeedScope) async {
        guard scope != selectedScope else { return }
        selectedScope = scope
        posts = []
        nextCursor = nil
        hasMorePages = true
        isLoadingMore = false
        await loadInitialFeed()
    }

    // Intentional Issue #2:
    // Refresh does not cancel an in-flight pagination request or guard against stale responses.
    func refresh() async {
        isRefreshing = true
        errorMessage = nil

        do {
            let page = try await feedService.refreshFeed(scope: selectedScope)
            posts = page.posts
            nextCursor = page.nextCursor
            hasMorePages = page.hasMore
            isRefreshing = false
        } catch {
            errorMessage = error.localizedDescription
            isRefreshing = false
        }
    }

    // Intentional Issues #1, #2, and #3:
    // 1. Appends page.posts directly without deduplicating overlapping post IDs.
    // 2. Does not coordinate with or cancel in-flight refresh() requests.
    // 3. Replaces feed state with top-level errorMessage and leaves isLoadingMore = true on failure.
    func loadNextPage() async {
        guard !isLoadingMore, hasMorePages, let cursor = nextCursor else {
            return
        }

        isLoadingMore = true

        do {
            let page = try await feedService.fetchNextPage(cursor: cursor, scope: selectedScope)
            posts.append(contentsOf: page.posts)
            nextCursor = page.nextCursor
            hasMorePages = page.hasMore
            isLoadingMore = false
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func retry() async {
        if posts.isEmpty {
            await loadInitialFeed()
        } else {
            await loadNextPage()
        }
    }

    func toggleLike(for post: Post) async {
        do {
            let updated = try await feedService.toggleLike(postID: post.id)
            for index in posts.indices where posts[index].id == post.id {
                posts[index].isLiked = updated.isLiked
                posts[index].likeCount = updated.likeCount
            }
        } catch {
            // Keep UI responsive in MVP; real error handling planned alongside optimistic updates.
        }
    }

    func toggleBookmark(for post: Post) async {
        do {
            let isBookmarked = try await bookmarkService.toggleBookmark(postID: post.id)
            for index in posts.indices where posts[index].id == post.id {
                posts[index].isBookmarked = isBookmarked
            }
        } catch {
            // Keep UI responsive in MVP.
        }
    }

    var duplicatePostCount: Int {
        let uniqueCount = Set(posts.map(\.id)).count
        return max(0, posts.count - uniqueCount)
    }
}
