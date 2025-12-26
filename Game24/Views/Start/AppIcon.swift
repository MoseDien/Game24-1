import SwiftUI

struct AppIcon: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color.blue.opacity(0.8),
                            Color.purple.opacity(0.8)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 150, height: 150)
                .shadow(color: Color.blue.opacity(0.4), radius: 20, x: 0, y: 10)

            Text("24")
                .font(.system(size: 48, weight: .bold))
                .foregroundColor(.white)
        }
    }
}
