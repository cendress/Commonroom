import SwiftUI

struct JoinedCommunitiesSection: View {
    let communities: [Community]
    let onSelectCommunity: (Community) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("My Communities")
                .font(.headline)
                .padding(.horizontal, 4)

            if communities.isEmpty {
                Text("You haven't joined any communities yet. Explore the Discover tab to find your people.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            } else {
                VStack(spacing: 0) {
                    ForEach(Array(communities.enumerated()), id: \.element.id) { index, community in
                        Button {
                            onSelectCommunity(community)
                        } label: {
                            HStack(spacing: 12) {
                                let accent = Color(hex: community.accentHex)
                                Image(systemName: community.iconName)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(accent)
                                    .frame(width: 34, height: 34)
                                    .background(accent.opacity(0.14), in: RoundedRectangle(cornerRadius: 9, style: .continuous))

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(community.name)
                                        .font(.subheadline.weight(.semibold))
                                        .foregroundStyle(.primary)
                                    Text("\(community.formattedMemberCount) members")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(.tertiary)
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 11)
                        }
                        .buttonStyle(.plain)

                        if index < communities.count - 1 {
                            Divider()
                                .padding(.leading, 60)
                        }
                    }
                }
                .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
        }
    }
}
