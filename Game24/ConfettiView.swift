    import SwiftUI

struct ConfettiView: View {
    @State private var isAnimating = false

    var body: some View {
        ZStack {
            ForEach(0..<50, id: \.self) { index in
                ConfettiParticle(
                    index: index,
                    isAnimating: isAnimating
                )
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 3)) {
                isAnimating = true
            }
        }
    }
}

struct ConfettiParticle: View {
    let index: Int
    let isAnimating: Bool

    private let colors: [Color] = [
        .red, .blue, .green, .yellow, .purple, .orange, .pink, .cyan
    ]

    private var randomColor: Color {
        colors[index % colors.count]
    }

    private var randomOffset: CGFloat {
        CGFloat.random(in: -150...150)
    }

    private var randomRotation: Angle {
        Angle(degrees: Double.random(in: 0...360))
    }

    private var animationDelay: Double {
        Double(index) * 0.02
    }

    var body: some View {
        Circle()
            .fill(randomColor)
            .frame(width: CGFloat.random(in: 6...12), height: CGFloat.random(in: 6...12))
            .rotationEffect(randomRotation)
            .offset(x: isAnimating ? randomOffset : 0, y: isAnimating ? CGFloat.random(in: 200...400) : -50)
            .opacity(isAnimating ? 0 : 1)
            .animation(
                Animation.easeOut(duration: Double.random(in: 2...3))
                    .delay(animationDelay),
                value: isAnimating
            )
    }
}
