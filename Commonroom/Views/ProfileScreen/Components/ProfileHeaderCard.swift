import SwiftUI

struct ProfileHeaderCard: View {
    let user: User
    let onEditBio: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 14) {
                AvatarView(
                    symbolName: user.avatarSymbol,
                    colorHex: user.avatarColorHex,
                    size: 64
                )

                VStack(alignment: .leading, spacing: 3) {
                    Text(user.displayName)
                        .font(.title3.bold())
                    Text("@\(user.handle)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Label(user.location, systemImage: "mappin.and.ellipse")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                }

                Spacer()

                Button("Edit", action: onEditBio)
                    .font(.subheadline.weight(.medium))
                    .buttonStyle(.bordered)
                    .controlSize(.small)
            }

            Text(user.bio)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    }
}
