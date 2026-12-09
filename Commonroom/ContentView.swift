import SwiftUI

struct ContentView: View {
    let environment: AppEnvironment

    @State private var homeViewModel: HomeViewModel
    @State private var discoveryViewModel: DiscoveryViewModel
    @State private var bookmarksViewModel: BookmarksViewModel
    @State private var profileViewModel: ProfileViewModel

    init(environment: AppEnvironment) {
        self.environment = environment
        _homeViewModel = State(initialValue: environment.makeHomeViewModel())
        _discoveryViewModel = State(initialValue: environment.makeDiscoveryViewModel())
        _bookmarksViewModel = State(initialValue: environment.makeBookmarksViewModel())
        _profileViewModel = State(initialValue: environment.makeProfileViewModel())
    }

    var body: some View {
        TabView {
            HomeView(
                viewModel: homeViewModel,
                feedService: environment.feedService,
                bookmarkService: environment.bookmarkService
            )
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }

            DiscoveryView(
                viewModel: discoveryViewModel,
                bookmarkService: environment.bookmarkService,
                communityService: environment.communityService
            )
            .tabItem {
                Label("Discover", systemImage: "safari.fill")
            }

            BookmarksView(
                viewModel: bookmarksViewModel,
                feedService: environment.feedService,
                bookmarkService: environment.bookmarkService
            )
            .tabItem {
                Label("Bookmarks", systemImage: "bookmark.fill")
            }

            ProfileView(
                viewModel: profileViewModel,
                feedService: environment.feedService,
                bookmarkService: environment.bookmarkService,
                communityService: environment.communityService
            )
            .tabItem {
                Label("Profile", systemImage: "person.crop.circle.fill")
            }
        }
    }
}

#Preview {
    ContentView(environment: AppEnvironment())
}
