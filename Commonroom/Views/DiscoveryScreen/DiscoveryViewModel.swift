import Foundation
import Observation

@Observable
final class DiscoveryViewModel {
    var communities: [Community] = []
    var selectedCategory: CommunityCategory = .all
    var searchQuery: String = ""
    var isLoading = false
    var errorMessage: String?

    private let communityService: CommunityServiceProtocol
    let feedService: FeedServiceProtocol

    init(
        communityService: CommunityServiceProtocol,
        feedService: FeedServiceProtocol
    ) {
        self.communityService = communityService
        self.feedService = feedService
    }

    var featuredCommunities: [Community] {
        communities.filter(\.isFeatured)
    }

    var showFeaturedCarousel: Bool {
        selectedCategory == .all
            && searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !featuredCommunities.isEmpty
    }

    func loadIfNeeded() async {
        guard communities.isEmpty && !isLoading else { return }
        await loadCommunities()
    }

    func loadCommunities() async {
        isLoading = true
        errorMessage = nil
        do {
            communities = try await communityService.fetchCommunities(
                category: selectedCategory,
                query: searchQuery
            )
            isLoading = false
        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
        }
    }

    func selectCategory(_ category: CommunityCategory) async {
        selectedCategory = category
        await loadCommunities()
    }

    func toggleMembership(for community: Community) async {
        do {
            let updated = try await communityService.toggleMembership(communityID: community.id)
            if let index = communities.firstIndex(where: { $0.id == updated.id }) {
                communities[index] = updated
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
