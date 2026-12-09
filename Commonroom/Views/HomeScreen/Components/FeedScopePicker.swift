import SwiftUI

struct FeedScopePicker: View {
    let selectedScope: FeedScope
    let onSelect: (FeedScope) -> Void

    var body: some View {
        HStack(spacing: 8) {
            ForEach(FeedScope.allCases) { scope in
                let isSelected = scope == selectedScope
                Button {
                    onSelect(scope)
                } label: {
                    Text(scope.rawValue)
                        .font(.subheadline.weight(isSelected ? .semibold : .medium))
                        .foregroundStyle(isSelected ? Color.white : Color.primary)
                        .padding(.horizontal, 14)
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
            Spacer()
        }
    }
}
