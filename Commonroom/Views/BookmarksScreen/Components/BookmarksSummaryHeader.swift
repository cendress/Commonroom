import SwiftUI

struct BookmarksSummaryHeader: View {
    let savedCount: Int
    let communityCount: Int

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "bookmark.square.fill")
                .font(.title2)
                .foregroundStyle(.tint)

            VStack(alignment: .leading, spacing: 2) {
                Text("\(savedCount) Saved Post\(savedCount == 1 ? "" : "s")")
                    .font(.subheadline.weight(.semibold))
                Text("Across \(communityCount) communit\(communityCount == 1 ? "y" : "ies") • Stored in memory")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(14)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .padding(.horizontal)
    }
}
