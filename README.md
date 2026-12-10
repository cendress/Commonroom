# Commonroom

Commonroom is an early-stage iOS 17+ consumer social app built with SwiftUI where users can browse interest-based communities, follow discussions, discover new rooms, and bookmark posts for later.

The codebase is structured as a realistic early MVP backed by protocol-oriented mock services and dependency injection, leaving room to evolve toward real networking, persistence, authentication, and automated testing.

---

## Tech Stack

- **UI**: SwiftUI (iOS 17.0+)
- **Architecture**: MVVM with `@Observable` view models
- **Concurrency**: Swift `async/await`
- **Dependencies**: None (100% Apple frameworks)
- **Data Layer**: Protocol-based services backed by an in-memory `MockDataStore`

---

## Project Structure

```text
Commonroom/
├── CommonroomApp.swift                 # App entry point; creates AppEnvironment
├── AppEnvironment.swift                # Dependency injection container & VM factories
├── ContentView.swift                   # Root TabView (Home, Discover, Bookmarks, Profile)
├── Assets.xcassets/                    # AppIcon and AccentColor
├── Models/
│   ├── Community.swift                 # Community, CommunitySummary, CommunityCategory
│   ├── Comment.swift                   # Post discussion replies
│   ├── FeedPage.swift                  # FeedScope and cursor-based FeedPage
│   ├── FeedSimulationConfig.swift      # Delay, overlap, and failure simulation settings
│   ├── Post.swift                      # Post & attachment types
│   └── User.swift                      # User & UserSummary
├── Services/
│   ├── Protocols/
│   │   ├── BookmarkServiceProtocol.swift
│   │   ├── CommunityServiceProtocol.swift
│   │   ├── FeedServiceProtocol.swift
│   │   └── UserProfileServiceProtocol.swift
│   └── Mock/
│       ├── MockBookmarkService.swift
│       ├── MockCommunityService.swift
│       ├── MockDataStore.swift         # Shared in-memory fictional communities, posts & comments
│       ├── MockFeedService.swift       # Simulated delays, page overlap & failure injection
│       └── MockUserProfileService.swift
├── Components/                         # Shared cross-screen UI components & theme
│   ├── AvatarView.swift
│   ├── CommunityBadgeView.swift
│   ├── PostCardView.swift
│   └── Theme.swift
└── Views/
    ├── HomeScreen/
    │   ├── HomeView.swift
    │   ├── HomeViewModel.swift
    │   └── Components/
    │       ├── FeedErrorView.swift
    │       ├── FeedPaginationFooter.swift
    │       ├── FeedScopePicker.swift
    │       ├── FeedSimulationBanner.swift
    │       ├── FeedSimulationSheet.swift
    │       └── PostDetailView.swift
    ├── DiscoveryScreen/
    │   ├── DiscoveryView.swift
    │   ├── DiscoveryViewModel.swift
    │   └── Components/
    │       ├── CategoryFilterStrip.swift
    │       ├── CommunityDetailView.swift
    │       ├── CommunityRowCard.swift
    │       └── FeaturedCommunityCard.swift
    ├── BookmarksScreen/
    │   ├── BookmarksView.swift
    │   ├── BookmarksViewModel.swift
    │   └── Components/
    │       ├── BookmarksFilterBar.swift
    │       └── BookmarksSummaryHeader.swift
    └── ProfileScreen/
        ├── ProfileView.swift
        ├── ProfileViewModel.swift
        └── Components/
            ├── DeveloperFeedLabSection.swift
            ├── JoinedCommunitiesSection.swift
            ├── ProfileHeaderCard.swift
            └── ProfileStatsRow.swift
```

---

## How to Run the App

1. Open `Commonroom.xcodeproj` in Xcode.
2. Select the **Commonroom** scheme and choose any iOS 17.0+ simulator (e.g., iPhone 15 Pro or iPhone 17).
3. Press **Cmd + R** to build and run.

You can also build from the command line:

```bash
xcodebuild -project Commonroom.xcodeproj -scheme Commonroom -destination 'platform=iOS Simulator,name=iPhone 17' build
```

---

## Current Limitations

- **In-memory mock data only**: All posts, communities, comments, likes, bookmarks, and profile edits live in `MockDataStore` and reset when the app relaunches.
- **No real networking or backend**: Services conform to async protocols so a real API client can be swapped in later, but no HTTP client exists yet.
- **No authentication or onboarding**: The app launches directly into a signed-in fictional profile (`@mayalin`).
- **No local persistence or offline cache**: Bookmarks, feed pages, and draft edits are not persisted to disk.
- **No optimistic rollback or conflict resolution**: Likes and bookmarks update locally via simple mock roundtrips without retry queues or rollback handling.
- **Minimal test coverage**: Unit and UI test targets exist as starter templates without regression coverage yet.


