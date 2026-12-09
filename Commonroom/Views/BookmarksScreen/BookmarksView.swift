import SwiftUI

struct BookmarksView: View {
    @State var viewModel: BookmarksViewModel
    let feedService: FeedServiceProtocol
    let bookmarkService: BookmarkServiceProtocol

    @State private var selectedPost: Post?

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.bookmarkedPosts.isEmpty {
                    ProgressView("Loading bookmarks...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.bookmarkedPosts.isEmpty {
                    ContentUnavailableView(
                        "No Saved Posts",
                        systemImage: "bookmark",
                        description: Text("Bookmark posts from your feed to revisit recipes, guides, and discussions later.")
                    )
                } else if viewModel.filteredPosts.isEmpty {
                    ContentUnavailableView.search(text: viewModel.searchQuery)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 14) {
                            BookmarksSummaryHeader(
                                savedCount: viewModel.bookmarkedPosts.count,
                                communityCount: viewModel.availableCommunities.count
                            )

                            if viewModel.availableCommunities.count > 1 {
                                BookmarksFilterBar(
                                    communities: viewModel.availableCommunities,
                                    selectedCommunityID: viewModel.selectedCommunityID
                                ) { communityID in
                                    viewModel.selectedCommunityID = communityID
                                }
                            }

                            ForEach(viewModel.filteredPosts) { post in
                                PostCardView(
                                    post: post,
                                    onTapPost: {
                                        selectedPost = post
                                    },
                                    onToggleLike: {
                                        Task { await viewModel.toggleLike(for: post) }
                                    },
                                    onToggleBookmark: {
                                        Task { await viewModel.removeBookmark(for: post) }
                                    }
                                )
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical, 12)
                    }
                }
            }
            .background(CommonroomTheme.groupedBackground)
            .navigationTitle("Bookmarks")
            .searchable(text: $viewModel.searchQuery, prompt: "Search saved posts...")
            .refreshable {
                await viewModel.loadBookmarks()
            }
            .navigationDestination(item: $selectedPost) { post in
                PostDetailView(
                    post: post,
                    feedService: feedService,
                    bookmarkService: bookmarkService,
                    onPostUpdated: { _ in
                        Task { await viewModel.loadBookmarks() }
                    }
                )
            }
            .onAppear {
                Task { await viewModel.loadBookmarks() }
            }
        }
    }
}
