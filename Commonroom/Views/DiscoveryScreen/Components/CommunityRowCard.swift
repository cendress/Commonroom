import SwiftUI

struct CommunityRowCard: View {
    let community: Community
    let onTap: () -> Void
    let onToggleJoin: () -> Void

    var body: some View {
        let accent = Color(hex: community.accentHex)

        HStack(alignment: .top, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(accent.opacity(0.15))
                Image(systemName: community.iconName)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(accent)
            }
            .frame(width: 48, height: 48)

            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .center) {
                    Text(community.name)
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .lineLimit(1)

                    Spacer(minLength: 8)

                    Button(action: onToggleJoin) {
                        Text(community.isJoined ? "Joined" : "Join")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(community.isJoined ? Color.primary : Color.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                community.isJoined ? AnyShapeStyle(CommonroomTheme.subtleSurface) : AnyShapeStyle(.tint),
                                in: Capsule()
                            )
                    }
                    .buttonStyle(.plain)
                }

                Text(community.tagline)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                HStack(spacing: 10) {
                    Label(community.category.rawValue, systemImage: community.category.symbolName)
                    Text("•")
                    Text("\(community.formattedMemberCount) members")
                }
                .font(.caption)
                .foregroundStyle(.tertiary)
                .padding(.top, 2)
            }
        }
        .padding(14)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(CommonroomTheme.separator.opacity(0.18), lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .onTapGesture(perform: onTap)
    }
}
