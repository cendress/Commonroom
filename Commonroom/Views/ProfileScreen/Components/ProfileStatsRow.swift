import SwiftUI

struct ProfileStatsRow: View {
    let postCount: Int
    let roomCount: Int
    let savedCount: Int

    var body: some View {
        HStack(spacing: 12) {
            statTile(value: "\(postCount)", label: "Posts")
            statTile(value: "\(roomCount)", label: "Rooms")
            statTile(value: "\(savedCount)", label: "Saved")
        }
    }

    private func statTile(value: String, label: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title3.bold())
                .monospacedDigit()
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(CommonroomTheme.cardBackground, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
