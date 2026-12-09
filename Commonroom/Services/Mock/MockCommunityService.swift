import Foundation

final class MockCommunityService: CommunityServiceProtocol {
    private let store: MockDataStore

    init(store: MockDataStore) {
        self.store = store
    }

    func fetchCommunities(category: CommunityCategory, query: String) async throws -> [Community] {
        try await Task.sleep(for: .milliseconds(180))
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        return store.communities.filter { community in
            let matchesCategory = (category == .all) || (community.category == category)
            let matchesQuery: Bool
            if trimmedQuery.isEmpty {
                matchesQuery = true
            } else {
                matchesQuery = community.name.lowercased().contains(trimmedQuery)
                    || community.tagline.lowercased().contains(trimmedQuery)
                    || community.tags.contains { $0.lowercased().contains(trimmedQuery) }
            }
            return matchesCategory && matchesQuery
        }
    }

    func toggleMembership(communityID: UUID) async throws -> Community {
        try await Task.sleep(for: .milliseconds(120))
        guard let index = store.communities.firstIndex(where: { $0.id == communityID }) else {
            throw FeedServiceError.serverUnavailable
        }
        store.communities[index].isJoined.toggle()
        store.communities[index].memberCount += store.communities[index].isJoined ? 1 : -1
        return store.communities[index]
    }

    func fetchJoinedCommunities() async throws -> [Community] {
        try await Task.sleep(for: .milliseconds(120))
        return store.communities.filter(\.isJoined)
    }
}
