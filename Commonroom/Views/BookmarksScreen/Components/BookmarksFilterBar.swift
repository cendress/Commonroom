import SwiftUI

struct BookmarksFilterBar: View {
    let communities: [CommunitySummary]
    let selectedCommunityID: UUID?
    let onSelect: (UUID?) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                filterChip(title: "All Saved", isSelected: selectedCommunityID == nil) {
                    onSelect(nil)
                }

                ForEach(communities) { community in
                    filterChip(
                        title: community.name,
                        isSelected: selectedCommunityID == community.id
                    ) {
                        onSelect(community.id)
                    }
                }
            }
            .padding(.horizontal)
        }
    }

    private func filterChip(title: String, isSelected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(isSelected ? .semibold : .medium))
                .foregroundStyle(isSelected ? Color.white : Color.primary)
                .padding(.horizontal, 13)
                .padding(.vertical, 7)
                .background(
                    isSelected ? AnyShapeStyle(.tint) : AnyShapeStyle(CommonroomTheme.cardBackground),
                    in: Capsule()
                )
                .overlay(
                    Capsule()
                        .strokeBorder(CommonroomTheme.separator.opacity(isSelected ? 0 : 0.25), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
