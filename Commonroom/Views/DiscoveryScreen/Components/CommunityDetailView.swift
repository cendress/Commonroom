import SwiftUI

struct CommunityDetailView: View {
    @State var community: Community
    let feedService: FeedServiceProtocol
    let bookmarkService: BookmarkServiceProtocol
    let onToggleMembership: (Community) async -> Community?

    @State private var posts: [Post] = []
    @State private var isLoadingPosts = false

    var body: some View {
        let accent = Color(hex: community.accentHex)

        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                headerCard(accent: accent)

                if !community.guidelines.isEmpty {
                    guidelinesCard
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Recent Posts")
                        .font(.headline)
                        .padding(.horizontal, 4)

                    if isLoadingPosts {
                        HStack {
                            Spacer()
                            ProgressView()
                            Spacer()
                        }
                        .padding(.vertical, 24)
                    } else if posts.isEmpty {
                        Text("No posts in this room yet.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding()
                    } else {
                        ForEach(posts) { post in
                            PostCardView(
                                post: post,
                                onToggleLike: {
                                    Task {
                                        if let updated = try? await feedService.toggleLike(postID: post.id),
                                           let index = posts.firstIndex(where: { $0.id == updated.id }) {
                                            posts[index] = updated
                                        }
                                    }
                                },
                                onToggleBookmark: {
                                    Task {
                                        if let isBookmarked = try? await bookmarkService.toggleBookmark(postID: post.id),
                                           let index = posts.firstIndex(where: { $0.id == post.id }) {
                                            posts[index].isBookmarked = isBookmarked
                                        }
                                    }
                                }
                            )
                        }
                    }
                }
            }
            .padding()
        }
        .background(CommonroomTheme.groupedBackground)
        .navigationTitle(community.name)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            isLoadingPosts = true
            posts = (try? await feedService.fetchPosts(forCommunityID: community.id)) ?? []
            isLoadingPosts = false
        }
    }

    private func headerCard(accent: Color) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(accent.opacity(0.16))
                    Image(systemName: community.iconName)
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(accent)
                }
                .frame(width: 54, height: 54)

                VStack(alignment: .leading, spacing: 3) {
                    Text(community.name)
                        .font(.title3.bold())
                    Text("\(community.formattedMemberCount) members • \(community.category.rawValue)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Button {
                    Task {
                        if let updated = await onToggleMembership(community) {
                            community = updated
                        }
                    }
                } label: {
                    Text(community.isJoined ? "Joined" : "Join")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(community.isJoined ? Color.primary : Color.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(
                            community.isJoined ? AnyShapeStyle(CommonroomTheme.subtleSurface) : AnyShapeStyle(accent),
                            in: Capsule()
                        )
                }
                .buttonStyle(.plain)
            }

            Text(community.description)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 6) {
                    ForEach(community.tags, id: \.self) { tag in
                        TagPillView(tag: tag)
                    }
                }
            }
        }
        .padding(16)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }

    private var guidelinesCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Room Guidelines", systemImage: "checklist")
                .font(.subheadline.weight(.semibold))

            ForEach(Array(community.guidelines.enumerated()), id: \.offset) { index, rule in
                HStack(alignment: .top, spacing: 8) {
                    Text("\(index + 1).")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text(rule)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
