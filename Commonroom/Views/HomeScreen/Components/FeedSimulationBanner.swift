import SwiftUI

struct FeedSimulationBanner: View {
    let label: String
    let isRefreshing: Bool
    let isLoadingMore: Bool
    let onOpenLab: () -> Void

    var body: some View {
        Button(action: onOpenLab) {
            HStack(spacing: 8) {
                Image(systemName: "flask.fill")
                    .font(.caption)
                    .foregroundStyle(.orange)

                Text(label)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Spacer()

                if isRefreshing || isLoadingMore {
                    ProgressView()
                        .controlSize(.mini)
                }

                Image(systemName: "chevron.right")
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color.orange.opacity(0.10), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .strokeBorder(Color.orange.opacity(0.25), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}
