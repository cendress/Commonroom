import SwiftUI

struct AvatarView: View {
    let symbolName: String
    let colorHex: String
    var size: CGFloat = 40

    var body: some View {
        let tint = Color(hex: colorHex)
        ZStack {
            Circle()
                .fill(tint.opacity(0.16))
            Circle()
                .strokeBorder(tint.opacity(0.30), lineWidth: 1)
            Image(systemName: symbolName)
                .font(.system(size: size * 0.42, weight: .semibold))
                .foregroundStyle(tint)
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}

#Preview {
    HStack(spacing: 12) {
        AvatarView(symbolName: "camera.aperture", colorHex: "#4F46E5", size: 44)
        AvatarView(symbolName: "cup.and.saucer.fill", colorHex: "#92400E", size: 36)
    }
    .padding()
}
