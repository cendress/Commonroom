import SwiftUI

struct HomeView: View {
    @State var viewModel: HomeViewModel
    let feedService: FeedServiceProtocol
    let bookmarkService: BookmarkServiceProtocol

    @State private var selectedPost: Post?
    @State private var isShowingSimulationSheet = false

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoadingInitial && viewModel.posts.isEmpty {
                    loadingState
                } else if let errorMessage = viewModel.errorMessage {
                    // Intentional Issue #3:
                    // Displaying a full-screen error hides any previously loaded posts.
                    FeedErrorView(
                        message: errorMessage,
                        isLoadingMore: viewModel.isLoadingMore,
                        onRetry: {
                            Task { await viewModel.retry() }
                        }
                    )
                } else if viewModel.posts.isEmpty {
                    ContentUnavailableView(
                        "No Posts Yet",
                        systemImage: "tray",
                        description: Text("Join more communities in Discover to fill your room feed.")
                    )
                } else {
                    feedScrollView
                }
            }
            .background(CommonroomTheme.groupedBackground)
            .navigationTitle("Commonroom")
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Button {
                        Task { await viewModel.refresh() }
                    } label: {
                        if viewModel.isRefreshing {
                            ProgressView()
                                .controlSize(.small)
                        } else {
                            Image(systemName: "arrow.clockwise")
                        }
                    }
                    .accessibilityLabel("Refresh feed")

                    Button {
                        isShowingSimulationSheet = true
                    } label: {
                        Image(systemName: viewModel.simulationSettings.failureMode == .none ? "flask" : "flask.fill")
                            .foregroundStyle(viewModel.simulationSettings.failureMode == .none ? Color.accentColor : Color.orange)
                    }
                    .accessibilityLabel("Feed Simulation Lab")
                }
            }
            .sheet(isPresented: $isShowingSimulationSheet) {
                FeedSimulationSheet(settings: viewModel.simulationSettings)
            }
            .navigationDestination(item: $selectedPost) { post in
                PostDetailView(
                    post: post,
                    feedService: feedService,
                    bookmarkService: bookmarkService,
                    onPostUpdated: { updated in
                        for index in viewModel.posts.indices where viewModel.posts[index].id == updated.id {
                            viewModel.posts[index] = updated
                        }
                    }
                )
            }
            .task {
                await viewModel.loadInitialIfNeeded()
            }
        }
    }

    private var loadingState: some View {
        VStack(spacing: 12) {
            ProgressView()
            Text("Loading your commonroom...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var feedScrollView: some View {
        ScrollView {
            VStack(spacing: 14) {
                FeedScopePicker(selectedScope: viewModel.selectedScope) { scope in
                    Task { await viewModel.selectScope(scope) }
                }

                if let simLabel = viewModel.simulationSettings.activeSummaryLabel {
                    FeedSimulationBanner(
                        label: simLabel,
                        isRefreshing: viewModel.isRefreshing,
                        isLoadingMore: viewModel.isLoadingMore,
                        onOpenLab: { isShowingSimulationSheet = true }
                    )
                }

                // Intentional Issue #1:
                // Iterating by offset renders duplicate Post IDs directly in the feed when pages overlap.
                LazyVStack(spacing: 14) {
                    ForEach(Array(viewModel.posts.enumerated()), id: \.offset) { index, post in
                        PostCardView(
                            post: post,
                            onTapPost: {
                                selectedPost = post
                            },
                            onToggleLike: {
                                Task { await viewModel.toggleLike(for: post) }
                            },
                            onToggleBookmark: {
                                Task { await viewModel.toggleBookmark(for: post) }
                            }
                        )
                        .onAppear {
                            if index == viewModel.posts.count - 1 {
                                Task { await viewModel.loadNextPage() }
                            }
                        }
                    }
                }

                FeedPaginationFooter(
                    postCount: viewModel.posts.count,
                    duplicateCount: viewModel.duplicatePostCount,
                    isLoadingMore: viewModel.isLoadingMore,
                    hasMorePages: viewModel.hasMorePages,
                    onLoadMore: {
                        Task { await viewModel.loadNextPage() }
                    }
                )
            }
            .padding(.horizontal)
            .padding(.vertical, 12)
        }
        .refreshable {
            await viewModel.refresh()
        }
    }
}
