import Foundation
import Observation

@Observable
final class AppEnvironment {
    let simulationSettings: FeedSimulationSettings
    let feedService: FeedServiceProtocol
    let communityService: CommunityServiceProtocol
    let bookmarkService: BookmarkServiceProtocol
    let userProfileService: UserProfileServiceProtocol
    let dataStore: MockDataStore

    init(
        dataStore: MockDataStore = MockDataStore(),
        simulationSettings: FeedSimulationSettings = FeedSimulationSettings()
    ) {
        self.dataStore = dataStore
        self.simulationSettings = simulationSettings
        self.feedService = MockFeedService(store: dataStore, simulationSettings: simulationSettings)
        self.communityService = MockCommunityService(store: dataStore)
        self.bookmarkService = MockBookmarkService(store: dataStore)
        self.userProfileService = MockUserProfileService(store: dataStore)
    }

    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(
            feedService: feedService,
            bookmarkService: bookmarkService,
            simulationSettings: simulationSettings
        )
    }

    func makeDiscoveryViewModel() -> DiscoveryViewModel {
        DiscoveryViewModel(
            communityService: communityService,
            feedService: feedService
        )
    }

    func makeBookmarksViewModel() -> BookmarksViewModel {
        BookmarksViewModel(
            bookmarkService: bookmarkService,
            feedService: feedService
        )
    }

    func makeProfileViewModel() -> ProfileViewModel {
        ProfileViewModel(
            userProfileService: userProfileService,
            communityService: communityService,
            bookmarkService: bookmarkService,
            simulationSettings: simulationSettings
        )
    }
}
