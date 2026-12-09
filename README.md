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

---

## Known Feed Reliability Issues & How to Reproduce Them

Commonroom includes a built-in **Feed Simulation Lab** to make local feed reliability issues easy to observe and reproduce. You can open it from:
- The **flask icon** in the top-right toolbar of the **Home** tab, or
- **Profile → Developer Tools → Feed Simulation Lab**.

### 1. Duplicate Posts When Loading Additional Pages

**Symptom:** Scrolling down to load Page 2 or Page 3 causes posts from the previous page boundary to appear more than once in the feed.

**How to reproduce:**
1. Open the **Home** tab (boundary overlap is enabled by default, or open **Feed Simulation Lab** and select **Repro: Duplicate Posts**).
2. Scroll to the bottom of Page 1 (7 posts) and trigger pagination (either by scrolling to the footer or tapping **Load More Posts**).
3. Observe the footer summary and scroll through the newly loaded posts: 2 posts from the end of Page 1 appear again in the list.

### 2. Feed State Issues When Refresh and Pagination Overlap

**Symptom:** Overlapping pull-to-refresh and pagination requests interfere with one another, causing stale page appends, wiped pages, or conflicting loading states.

**How to reproduce:**
1. Open **Feed Simulation Lab** and select **Repro: Refresh / Page Race** (sets a `2.50s` refresh delay and `0.35s` pagination delay).
2. Close the lab and scroll to the bottom of Page 1.
3. Tap the **Refresh** button in the top-right toolbar (or pull to refresh), and while the refresh spinner is active, immediately tap **Load More Posts**.
4. Observe that Page 2 finishes loading first (increasing the feed to 14 posts), and roughly two seconds later the slower refresh finishes and overwrites the feed back to Page 1.
5. You can also test the reverse timing by swapping the sliders in **Feed Simulation Lab** (for example, `0.35s` refresh delay and `2.50s` pagination delay), tapping **Load More Posts**, and immediately tapping **Refresh**—the older pagination request completes after refresh and mutates the freshly refreshed feed.

### 3. Losing Existing Content and Broken Retry When Pagination Fails

**Symptom:** When loading an additional page fails, previously loaded posts disappear and are replaced by a full-screen error state, and attempting to retry pagination fails to recover.

**How to reproduce:**
1. Open **Feed Simulation Lab** and select **Repro: Pagination Failure** (arms **Fail Next Page**).
2. Close the lab, scroll to the bottom of the feed, and tap **Load More Posts** (or scroll until pagination triggers).
3. When the simulated pagination error occurs, observe that all previously loaded posts disappear and are replaced by the full-screen **Couldn't Load Feed** view.
4. Tap **Try Again** on the error screen and observe that pagination does not recover.
