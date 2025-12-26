import SwiftUI

struct ConfettiView: View {
    var intensity: Int = 50  // 彩带数量，默认50个
    @State private var isAnimating = false

    var body: some View {
        ZStack {
            ForEach(0..<intensity, id: \.self) { index in
                ConfettiParticle(
                    index: index,
                    isAnimating: isAnimating,
                    screenHeight: 800
                )
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 3)) {
                isAnimating = true
            }
        }
    }
}

struct ConfettiParticle: View {
    let index: Int
    let isAnimating: Bool
    let screenHeight: CGFloat

    private var colors: [Color] {
        [
            .red, .blue, .green, .yellow, .orange, .purple, .pink,
            Color(red: 1.0, green: 0.5, blue: 0.0),
            Color(red: 0.0, green: 0.8, blue: 1.0),
            Color(red: 1.0, green: 0.8, blue: 0.0)
        ]
    }

    private var randomColor: Color {
        colors[index % colors.count]
    }

    private var startX: CGFloat {
        CGFloat.random(in: 0...400)
    }

    private var startY: CGFloat {
        CGFloat.random(in: -100...0)  // 从屏幕上方开始
    }

    private var randomRotation: Angle {
        Angle(degrees: Double.random(in: 0...720))
    }

    private var randomScale: CGFloat {
        CGFloat.random(in: 0.5...1.2)
    }

    private var endY: CGFloat {
        screenHeight + CGFloat.random(in: 50...200)  // 落到屏幕下方
    }

    private var endX: CGFloat {
        startX + CGFloat.random(in: -150...150)  // 左右飘散
    }

    private var fallDuration: Double {
        Double.random(in: 4...6)  // 4-6秒下落时间
    }

    private var delay: Double {
        Double.random(in: 0...1.5)  // 随机延迟
    }

    var body: some View {
        GeometryReader { geometry in
            Circle()
                .fill(randomColor)
                .frame(width: 10, height: 10)
                .scaleEffect(isAnimating ? randomScale : 0)
                .rotationEffect(isAnimating ? randomRotation : .zero)
                .position(
                    x: isAnimating ? endX : startX,
                    y: isAnimating ? endY : startY
                )
                .opacity(isAnimating ? 0 : 1)
                .animation(
                    .easeOut(duration: fallDuration)
                    .delay(delay),
                    value: isAnimating
                )
        }
    }
}

#Preview {
    VStack {
        Text("Celebration!")
            .font(.largeTitle)
            .padding()
        ConfettiView(intensity: 50)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    .background(Color.gray.opacity(0.3))
}
