import SwiftUI

struct CategoryFilterStrip: View {
    let selectedCategory: CommunityCategory
    let onSelect: (CommunityCategory) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(CommunityCategory.allCases) { category in
                    let isSelected = category == selectedCategory
                    Button {
                        onSelect(category)
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: category.symbolName)
                                .font(.caption)
                            Text(category.rawValue)
                                .font(.subheadline.weight(isSelected ? .semibold : .medium))
                        }
                        .foregroundStyle(isSelected ? Color.white : Color.primary)
                        .padding(.horizontal, 13)
                        .padding(.vertical, 8)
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
            .padding(.horizontal)
        }
    }
}
