import SwiftUI

struct DiscoveryView: View {
    @State var viewModel: DiscoveryViewModel
    let bookmarkService: BookmarkServiceProtocol
    let communityService: CommunityServiceProtocol

    @State private var selectedCommunity: Community?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    CategoryFilterStrip(selectedCategory: viewModel.selectedCategory) { category in
                        Task { await viewModel.selectCategory(category) }
                    }

                    if viewModel.isLoading && viewModel.communities.isEmpty {
                        HStack {
                            Spacer()
                            ProgressView("Finding communities...")
                            Spacer()
                        }
                        .padding(.vertical, 48)
                    } else if viewModel.communities.isEmpty {
                        ContentUnavailableView.search(text: viewModel.searchQuery)
                            .padding(.top, 32)
                    } else {
                        if viewModel.showFeaturedCarousel {
                            featuredSection
                        }

                        allCommunitiesSection
                    }
                }
                .padding(.vertical, 12)
            }
            .background(CommonroomTheme.groupedBackground)
            .navigationTitle("Discover")
            .searchable(text: $viewModel.searchQuery, prompt: "Search communities, topics...")
            .onChange(of: viewModel.searchQuery) {
                Task { await viewModel.loadCommunities() }
            }
            .refreshable {
                await viewModel.loadCommunities()
            }
            .navigationDestination(item: $selectedCommunity) { community in
                CommunityDetailView(
                    community: community,
                    feedService: viewModel.feedService,
                    bookmarkService: bookmarkService,
                    onToggleMembership: { target in
                        await viewModel.toggleMembership(for: target)
                        return viewModel.communities.first { $0.id == target.id }
                    }
                )
            }
            .task {
                await viewModel.loadIfNeeded()
            }
        }
    }

    private var featuredSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Featured Rooms")
                .font(.headline)
                .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(viewModel.featuredCommunities) { community in
                        FeaturedCommunityCard(
                            community: community,
                            onTap: {
                                selectedCommunity = community
                            },
                            onToggleJoin: {
                                Task { await viewModel.toggleMembership(for: community) }
                            }
                        )
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    private var allCommunitiesSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(viewModel.selectedCategory == .all ? "Browse Communities" : viewModel.selectedCategory.rawValue)
                .font(.headline)
                .padding(.horizontal)

            LazyVStack(spacing: 12) {
                ForEach(viewModel.communities) { community in
                    CommunityRowCard(
                        community: community,
                        onTap: {
                            selectedCommunity = community
                        },
                        onToggleJoin: {
                            Task { await viewModel.toggleMembership(for: community) }
                        }
                    )
                }
            }
            .padding(.horizontal)
        }
    }
}
