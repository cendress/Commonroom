import Foundation
import Observation

@Observable
final class ProfileViewModel {
    var user: User?
    var joinedCommunities: [Community] = []
    var authoredPosts: [Post] = []
    var savedPostCount: Int = 0
    var isLoading = false

    private let userProfileService: UserProfileServiceProtocol
    private let communityService: CommunityServiceProtocol
    private let bookmarkService: BookmarkServiceProtocol
    let simulationSettings: FeedSimulationSettings

    init(
        userProfileService: UserProfileServiceProtocol,
        communityService: CommunityServiceProtocol,
        bookmarkService: BookmarkServiceProtocol,
        simulationSettings: FeedSimulationSettings
    ) {
        self.userProfileService = userProfileService
        self.communityService = communityService
        self.bookmarkService = bookmarkService
        self.simulationSettings = simulationSettings
    }

    func loadProfile() async {
        isLoading = true
        async let fetchedUser = userProfileService.fetchCurrentUser()
        async let fetchedRooms = communityService.fetchJoinedCommunities()
        async let fetchedPosts = userProfileService.fetchAuthoredPosts()
        async let fetchedBookmarks = bookmarkService.fetchBookmarkedPosts()

        user = try? await fetchedUser
        joinedCommunities = (try? await fetchedRooms) ?? []
        authoredPosts = (try? await fetchedPosts) ?? []
        savedPostCount = ((try? await fetchedBookmarks) ?? []).count
        isLoading = false
    }

    func updateBio(_ newBio: String) async {
        if let updated = try? await userProfileService.updateBio(newBio) {
            user = updated
        }
    }
}
