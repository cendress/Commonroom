import Foundation

protocol CommunityServiceProtocol {
    func fetchCommunities(category: CommunityCategory, query: String) async throws -> [Community]
    func toggleMembership(communityID: UUID) async throws -> Community
    func fetchJoinedCommunities() async throws -> [Community]
}
