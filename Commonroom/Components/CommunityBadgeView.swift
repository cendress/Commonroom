import SwiftUI

struct CommunityBadgeView: View {
    let community: CommunitySummary

    var body: some View {
        let accent = Color(hex: community.accentHex)
        HStack(spacing: 5) {
            Image(systemName: community.iconName)
                .font(.caption2.weight(.semibold))
            Text(community.name)
                .font(.caption.weight(.semibold))
                .lineLimit(1)
        }
        .foregroundStyle(accent)
        .padding(.horizontal, 9)
        .padding(.vertical, 4)
        .background(accent.opacity(0.12), in: Capsule())
    }
}

struct TagPillView: View {
    let tag: String

    var body: some View {
        Text("#\(tag)")
            .font(.caption2.weight(.medium))
            .foregroundStyle(.secondary)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(CommonroomTheme.subtleSurface, in: Capsule())
    }
}
