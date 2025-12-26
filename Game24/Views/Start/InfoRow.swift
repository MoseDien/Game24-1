import SwiftUI

struct InfoRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: 20) {
            iconCircle
            textContent
            Spacer()
        }
        .padding(.horizontal, 25)
    }

    private var iconCircle: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.blue.opacity(0.2),
                            Color.purple.opacity(0.2)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 60, height: 60)

            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.blue)
        }
    }

    private var textContent: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.primary)

            Text(description)
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.secondary)
        }
    }
}
