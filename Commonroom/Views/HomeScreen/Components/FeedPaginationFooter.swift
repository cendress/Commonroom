import SwiftUI

struct FeedPaginationFooter: View {
    let postCount: Int
    let duplicateCount: Int
    let isLoadingMore: Bool
    let hasMorePages: Bool
    let onLoadMore: () -> Void

    var body: some View {
        VStack(spacing: 10) {
            if isLoadingMore {
                HStack(spacing: 10) {
                    ProgressView()
                    Text("Loading more posts...")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
            } else if hasMorePages {
                Button(action: onLoadMore) {
                    HStack(spacing: 6) {
                        Image(systemName: "arrow.down.circle")
                        Text("Load More Posts")
                    }
                    .font(.subheadline.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .strokeBorder(CommonroomTheme.separator.opacity(0.25), lineWidth: 1)
                    )
                }
                .buttonStyle(.plain)
            } else {
                Text("You're all caught up")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
                    .padding(.top, 4)
            }

            HStack(spacing: 6) {
                Text("\(postCount) posts in feed")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)

                if duplicateCount > 0 {
                    Text("• \(duplicateCount) duplicate\(duplicateCount == 1 ? "" : "s")")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.orange)
                }
            }
        }
        .padding(.vertical, 8)
    }
}
