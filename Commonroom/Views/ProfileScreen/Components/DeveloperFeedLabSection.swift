import SwiftUI

struct DeveloperFeedLabSection: View {
    let simulationSettings: FeedSimulationSettings
    let onOpenSimulationLab: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Developer Tools")
                .font(.headline)
                .padding(.horizontal, 4)

            Button(action: onOpenSimulationLab) {
                HStack(spacing: 12) {
                    Image(systemName: "flask.fill")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.orange)
                        .frame(width: 34, height: 34)
                        .background(Color.orange.opacity(0.14), in: RoundedRectangle(cornerRadius: 9, style: .continuous))

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Feed Simulation Lab")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.primary)

                        Text(simulationSettings.activeSummaryLabel ?? "Configure delays, page overlap & failure modes")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }

                    Spacer()

                    Image(systemName: "chevron.right")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.tertiary)
                }
                .padding(14)
                .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .buttonStyle(.plain)

            HStack {
                Text("Environment")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Local Mock Services (MVP)")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 4)
        }
    }
}
