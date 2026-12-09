import SwiftUI

struct ProfileView: View {
    @State var viewModel: ProfileViewModel
    let feedService: FeedServiceProtocol
    let bookmarkService: BookmarkServiceProtocol
    let communityService: CommunityServiceProtocol

    @State private var selectedCommunity: Community?
    @State private var selectedPost: Post?
    @State private var isShowingSimulationSheet = false
    @State private var isShowingBioEditor = false
    @State private var draftBio = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    if let user = viewModel.user {
                        ProfileHeaderCard(user: user) {
                            draftBio = user.bio
                            isShowingBioEditor = true
                        }

                        ProfileStatsRow(
                            postCount: viewModel.authoredPosts.count,
                            roomCount: viewModel.joinedCommunities.count,
                            savedCount: viewModel.savedPostCount
                        )

                        JoinedCommunitiesSection(communities: viewModel.joinedCommunities) { community in
                            selectedCommunity = community
                        }

                        if !viewModel.authoredPosts.isEmpty {
                            authoredPostsSection
                        }

                        DeveloperFeedLabSection(simulationSettings: viewModel.simulationSettings) {
                            isShowingSimulationSheet = true
                        }
                    } else if viewModel.isLoading {
                        HStack {
                            Spacer()
                            ProgressView("Loading profile...")
                            Spacer()
                        }
                        .padding(.vertical, 60)
                    }
                }
                .padding()
            }
            .background(CommonroomTheme.groupedBackground)
            .navigationTitle("Profile")
            .refreshable {
                await viewModel.loadProfile()
            }
            .sheet(isPresented: $isShowingSimulationSheet) {
                FeedSimulationSheet(settings: viewModel.simulationSettings)
            }
            .alert("Edit Bio", isPresented: $isShowingBioEditor) {
                TextField("Tell communities what you're into...", text: $draftBio)
                Button("Cancel", role: .cancel) {}
                Button("Save") {
                    Task { await viewModel.updateBio(draftBio) }
                }
            }
            .navigationDestination(item: $selectedCommunity) { community in
                CommunityDetailView(
                    community: community,
                    feedService: feedService,
                    bookmarkService: bookmarkService,
                    onToggleMembership: { target in
                        let updated = try? await communityService.toggleMembership(communityID: target.id)
                        await viewModel.loadProfile()
                        return updated
                    }
                )
            }
            .navigationDestination(item: $selectedPost) { post in
                PostDetailView(
                    post: post,
                    feedService: feedService,
                    bookmarkService: bookmarkService,
                    onPostUpdated: { _ in
                        Task { await viewModel.loadProfile() }
                    }
                )
            }
            .onAppear {
                Task { await viewModel.loadProfile() }
            }
        }
    }

    private var authoredPostsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Your Posts")
                .font(.headline)
                .padding(.horizontal, 4)

            ForEach(viewModel.authoredPosts) { post in
                PostCardView(
                    post: post,
                    onTapPost: {
                        selectedPost = post
                    },
                    onToggleLike: {
                        Task {
                            _ = try? await feedService.toggleLike(postID: post.id)
                            await viewModel.loadProfile()
                        }
                    },
                    onToggleBookmark: {
                        Task {
                            _ = try? await bookmarkService.toggleBookmark(postID: post.id)
                            await viewModel.loadProfile()
                        }
                    }
                )
            }
        }
    }
}
