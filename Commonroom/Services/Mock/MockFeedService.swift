import Foundation

final class MockFeedService: FeedServiceProtocol {
    private let store: MockDataStore
    private let simulationSettings: FeedSimulationSettings
    private let pageSize = 7

    init(store: MockDataStore, simulationSettings: FeedSimulationSettings) {
        self.store = store
        self.simulationSettings = simulationSettings
    }

    func fetchInitialFeed(scope: FeedScope) async throws -> FeedPage {
        try await Task.sleep(for: .seconds(simulationSettings.initialDelaySeconds))

        if simulationSettings.failureMode == .failInitialLoad {
            throw FeedServiceError.serverUnavailable
        }

        return buildPage(pageNumber: 1, scope: scope, includeOverlap: false)
    }

    func refreshFeed(scope: FeedScope) async throws -> FeedPage {
        try await Task.sleep(for: .seconds(simulationSettings.refreshDelaySeconds))

        if simulationSettings.failureMode == .failRefresh {
            throw FeedServiceError.serverUnavailable
        }

        return buildPage(pageNumber: 1, scope: scope, includeOverlap: false)
    }

    func fetchNextPage(cursor: String, scope: FeedScope) async throws -> FeedPage {
        try await Task.sleep(for: .seconds(simulationSettings.paginationDelaySeconds))

        switch simulationSettings.failureMode {
        case .failNextPagination:
            simulationSettings.failureMode = .none
            throw FeedServiceError.networkTimeout
        case .failEveryPagination:
            throw FeedServiceError.networkTimeout
        default:
            break
        }

        guard let pageNumber = parsePageNumber(from: cursor) else {
            throw FeedServiceError.invalidCursor
        }

        return buildPage(
            pageNumber: pageNumber,
            scope: scope,
            includeOverlap: simulationSettings.overlappingPageDataEnabled
        )
    }

    func toggleLike(postID: UUID) async throws -> Post {
        try await Task.sleep(for: .milliseconds(120))
        guard let index = store.posts.firstIndex(where: { $0.id == postID }) else {
            throw FeedServiceError.serverUnavailable
        }
        store.posts[index].isLiked.toggle()
        store.posts[index].likeCount += store.posts[index].isLiked ? 1 : -1
        return store.posts[index]
    }

    func fetchComments(for postID: UUID) async throws -> [Comment] {
        try await Task.sleep(for: .milliseconds(180))
        return store.commentsByPostID[postID] ?? []
    }

    func addComment(body: String, to postID: UUID) async throws -> Comment {
        try await Task.sleep(for: .milliseconds(200))
        let comment = Comment(
            id: UUID(),
            postID: postID,
            author: store.currentUser.summary,
            body: body,
            createdAt: Date(),
            likeCount: 0
        )
        store.commentsByPostID[postID, default: []].append(comment)
        if let index = store.posts.firstIndex(where: { $0.id == postID }) {
            store.posts[index].commentCount += 1
        }
        return comment
    }

    func fetchPosts(forCommunityID communityID: UUID) async throws -> [Post] {
        try await Task.sleep(for: .milliseconds(220))
        return store.posts.filter { $0.community.id == communityID }
    }

    private func parsePageNumber(from cursor: String) -> Int? {
        guard cursor.hasPrefix("page_"),
              let number = Int(cursor.replacingOccurrences(of: "page_", with: "")),
              number >= 2 else {
            return nil
        }
        return number
    }

    private func buildPage(pageNumber: Int, scope: FeedScope, includeOverlap: Bool) -> FeedPage {
        let filteredPosts: [Post]
        switch scope {
        case .forYou:
            filteredPosts = store.posts
        case .joined:
            let joinedIDs = store.joinedCommunityIDs
            filteredPosts = store.posts.filter { joinedIDs.contains($0.community.id) }
        }

        let baseStart = (pageNumber - 1) * pageSize
        guard baseStart < filteredPosts.count else {
            return FeedPage(posts: [], nextCursor: nil, hasMore: false, pageNumber: pageNumber)
        }

        // Intentional simulation of cursor drift / ranking overlap across page boundaries.
        let overlap = (pageNumber > 1 && includeOverlap) ? min(simulationSettings.overlapItemCount, baseStart) : 0
        let startIndex = max(0, baseStart - overlap)
        let endIndex = min(filteredPosts.count, baseStart + pageSize)

        let pageSlice = Array(filteredPosts[startIndex..<endIndex])
        let hasMore = endIndex < filteredPosts.count
        let nextCursor = hasMore ? "page_\(pageNumber + 1)" : nil

        return FeedPage(
            posts: pageSlice,
            nextCursor: nextCursor,
            hasMore: hasMore,
            pageNumber: pageNumber
        )
    }
}
