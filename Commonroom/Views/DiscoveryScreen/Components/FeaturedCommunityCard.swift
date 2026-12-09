import SwiftUI

struct FeaturedCommunityCard: View {
    let community: Community
    let onTap: () -> Void
    let onToggleJoin: () -> Void

    var body: some View {
        let accent = Color(hex: community.accentHex)

        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(accent.opacity(0.16))
                    Image(systemName: community.iconName)
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(accent)
                }
                .frame(width: 44, height: 44)

                Spacer()

                Button(action: onToggleJoin) {
                    Text(community.isJoined ? "Joined" : "Join")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(community.isJoined ? Color.secondary : Color.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(
                            community.isJoined ? AnyShapeStyle(CommonroomTheme.subtleSurface) : AnyShapeStyle(accent),
                            in: Capsule()
                        )
                }
                .buttonStyle(.plain)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(community.name)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Text(community.tagline)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)

            HStack(spacing: 6) {
                Image(systemName: "person.2.fill")
                    .font(.caption2)
                Text("\(community.formattedMemberCount) members")
                    .font(.caption.weight(.medium))
            }
            .foregroundStyle(.secondary)
        }
        .padding(14)
        .frame(width: 224, height: 170, alignment: .leading)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(accent.opacity(0.22), lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .onTapGesture(perform: onTap)
    }
}
