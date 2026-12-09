import SwiftUI

struct PostCardView: View {
    let post: Post
    var onTapPost: (() -> Void)? = nil
    var onTapCommunity: (() -> Void)? = nil
    var onToggleLike: () -> Void
    var onToggleBookmark: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            headerRow

            if let title = post.title, !title.isEmpty {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Text(post.body)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)

            if let attachment = post.attachment {
                attachmentView(attachment)
            }

            if !post.tags.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(post.tags, id: \.self) { tag in
                            TagPillView(tag: tag)
                        }
                    }
                }
            }

            Divider()
                .overlay(CommonroomTheme.separator.opacity(0.35))

            actionRow
        }
        .padding(CommonroomTheme.cardPadding)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: CommonroomTheme.cardCornerRadius, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: CommonroomTheme.cardCornerRadius, style: .continuous)
                .strokeBorder(CommonroomTheme.separator.opacity(0.18), lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: CommonroomTheme.cardCornerRadius, style: .continuous))
        .onTapGesture {
            onTapPost?()
        }
    }

    private var headerRow: some View {
        HStack(alignment: .center, spacing: 10) {
//            AvatarView(
//                symbolName: post.author.avatarSymbol,
//                colorHex: post.author.avatarColorHex,
//                size: 38
//            )

            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 6) {
                    Text(post.author.displayName)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)

//                    if let badge = post.author.roleBadge {
//                        Text(badge)
//                            .font(.caption2.weight(.semibold))
//                            .foregroundStyle(.tint)
//                            .padding(.horizontal, 6)
//                            .padding(.vertical, 2)
//                            .background(.tint.opacity(0.12), in: Capsule())
//                    }

                    Text("• \(post.relativeTimestamp)")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }

                Text("@\(post.author.handle)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 8)

            if let onTapCommunity {
                Button(action: onTapCommunity) {
                    CommunityBadgeView(community: post.community)
                }
                .buttonStyle(.plain)
            } else {
                CommunityBadgeView(community: post.community)
            }
        }
    }

    @ViewBuilder
    private func attachmentView(_ attachment: PostAttachment) -> some View {
        switch attachment {
        case .visualCard(let card):
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [Color(hex: card.startHex), Color(hex: card.endHex)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    Image(systemName: card.symbolName)
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.white)
                }
                .frame(width: 56, height: 56)

                VStack(alignment: .leading, spacing: 3) {
                    Text(card.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                    Text(card.caption)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
                Spacer()
            }
            .padding(10)
            .background(CommonroomTheme.subtleSurface, in: RoundedRectangle(cornerRadius: 12, style: .continuous))

        case .linkPreview(let link):
            HStack(alignment: .top, spacing: 10) {
                Image(systemName: link.symbolName)
                    .font(.headline)
                    .foregroundStyle(.tint)
                    .frame(width: 34, height: 34)
                    .background(.tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 8, style: .continuous))

                VStack(alignment: .leading, spacing: 3) {
                    Text(link.domain.uppercased())
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text(link.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                    Text(link.summary)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
                Spacer(minLength: 0)
            }
            .padding(12)
            .background(CommonroomTheme.subtleSurface, in: RoundedRectangle(cornerRadius: 12, style: .continuous))

        case .checklist(let list):
            VStack(alignment: .leading, spacing: 6) {
                Text(list.heading)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                ForEach(list.items, id: \.self) { item in
                    HStack(alignment: .top, spacing: 6) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.caption)
                            .foregroundStyle(.tint)
                            .padding(.top, 2)
                        Text(item)
                            .font(.caption)
                            .foregroundStyle(.primary)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            .background(CommonroomTheme.subtleSurface, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
    }

    private var actionRow: some View {
        HStack(spacing: 20) {
            Button(action: onToggleLike) {
                HStack(spacing: 5) {
                    Image(systemName: post.isLiked ? "heart.fill" : "heart")
                        .foregroundStyle(post.isLiked ? Color.pink : Color.secondary)
                    Text("\(post.likeCount)")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(post.isLiked ? Color.pink : Color.secondary)
                }
            }
            .buttonStyle(.plain)
            .accessibilityLabel(post.isLiked ? "Unlike post" : "Like post")

            Button {
                onTapPost?()
            } label: {
                HStack(spacing: 5) {
                    Image(systemName: "bubble.right")
                    Text("\(post.commentCount)")
                        .font(.caption.weight(.medium))
                }
                .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Comments, \(post.commentCount)")

            Spacer()

            Button(action: onToggleBookmark) {
                Image(systemName: post.isBookmarked ? "bookmark.fill" : "bookmark")
                    .foregroundStyle(post.isBookmarked ? AnyShapeStyle(.tint) : AnyShapeStyle(.secondary))
            }
            .buttonStyle(.plain)
            .accessibilityLabel(post.isBookmarked ? "Remove bookmark" : "Bookmark post")
        }
        .font(.subheadline)
    }
}
