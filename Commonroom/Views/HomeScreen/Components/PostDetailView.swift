import SwiftUI

struct PostDetailView: View {
    @State var post: Post
    let feedService: FeedServiceProtocol
    let bookmarkService: BookmarkServiceProtocol
    var onPostUpdated: ((Post) -> Void)? = nil

    @State private var comments: [Comment] = []
    @State private var isLoadingComments = false
    @State private var newCommentText = ""
    @State private var isSubmitting = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                PostCardView(
                    post: post,
                    onToggleLike: {
                        Task {
                            if let updated = try? await feedService.toggleLike(postID: post.id) {
                                post = updated
                                onPostUpdated?(updated)
                            }
                        }
                    },
                    onToggleBookmark: {
                        Task {
                            if let bookmarked = try? await bookmarkService.toggleBookmark(postID: post.id) {
                                post.isBookmarked = bookmarked
                                onPostUpdated?(post)
                            }
                        }
                    }
                )

                VStack(alignment: .leading, spacing: 12) {
                    Text("Discussion (\(comments.count))")
                        .font(.headline)
                        .padding(.horizontal, 4)

                    if isLoadingComments {
                        HStack {
                            Spacer()
                            ProgressView()
                            Spacer()
                        }
                        .padding(.vertical, 20)
                    } else if comments.isEmpty {
                        Text("No replies yet. Start the conversation below.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding(16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                    } else {
                        ForEach(comments) { comment in
                            commentRow(comment)
                        }
                    }
                }
            }
            .padding()
        }
        .background(CommonroomTheme.groupedBackground)
        .navigationTitle(post.community.name)
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            commentComposer
        }
        .task {
            await loadComments()
        }
    }

    private func commentRow(_ comment: Comment) -> some View {
        HStack(alignment: .top, spacing: 10) {
            AvatarView(
                symbolName: comment.author.avatarSymbol,
                colorHex: comment.author.avatarColorHex,
                size: 32
            )

            VStack(alignment: .leading, spacing: 4) {
                HStack(spacing: 6) {
                    Text(comment.author.displayName)
                        .font(.subheadline.weight(.semibold))
                    Text("@\(comment.author.handle)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(comment.relativeTimestamp)
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                }

                Text(comment.body)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(12)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }

    private var commentComposer: some View {
        HStack(spacing: 10) {
            TextField("Add a reply...", text: $newCommentText, axis: .vertical)
                .lineLimit(1...3)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(CommonroomTheme.subtleSurface, in: RoundedRectangle(cornerRadius: 18, style: .continuous))

            Button {
                Task { await submitComment() }
            } label: {
                if isSubmitting {
                    ProgressView()
                        .controlSize(.small)
                } else {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                }
            }
            .disabled(newCommentText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || isSubmitting)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(.bar)
    }

    private func loadComments() async {
        isLoadingComments = true
        comments = (try? await feedService.fetchComments(for: post.id)) ?? []
        isLoadingComments = false
    }

    private func submitComment() async {
        let trimmed = newCommentText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        isSubmitting = true
        if let created = try? await feedService.addComment(body: trimmed, to: post.id) {
            comments.append(created)
            post.commentCount += 1
            onPostUpdated?(post)
            newCommentText = ""
        }
        isSubmitting = false
    }
}
