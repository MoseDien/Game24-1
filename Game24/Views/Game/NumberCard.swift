import SwiftUI

struct NumberCard: View {
    let number: Int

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
                .frame(width: 80, height: 80)
                .shadow(color: Color.black.opacity(0.2), radius: 8, x: 0, y: 4)

            Text("\(number)")
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.white)
        }
    }
}
