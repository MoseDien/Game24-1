import SwiftUI

struct ContentView: View {
    @StateObject private var gameModel = GameModel()

    var body: some View {
        VStack(spacing: 40) {
            // 顶部：显示4个数字
            VStack(spacing: 20) {
                Text("24点挑战")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                HStack(spacing: 20) {
                    ForEach(0..<4, id: \.self) { index in
                        if index < gameModel.numbers.count {
                            NumberCard(number: gameModel.numbers[index])
                        }
                    }
                }
            }
            .padding(.top, 60)

            Spacer()

            // 中间：计时器
            VStack(spacing: 10) {
                Text("用时")
                    .font(.headline)
                    .foregroundColor(.secondary)

                Text(gameModel.formattedTime)
                    .font(.system(size: 48, weight: .bold, design: .monospaced))
                    .foregroundColor(.primary)
            }

            Spacer()

            // 答案显示区域
            if gameModel.showSolution {
                VStack(spacing: 15) {
                    if gameModel.hasSolution {
                        Text("参考答案")
                            .font(.headline)
                            .foregroundColor(.secondary)

                        Text(gameModel.solution)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.green)
                            .padding()
                            .background(Color.green.opacity(0.1))
                            .cornerRadius(12)
                    } else {
                        Text("无答案")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.red)
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(12)
                    }
                }
                .padding(.bottom, 20)
                .transition(.opacity.combined(with: .move(edge: .bottom)))
            }

            // 底部：两个按钮
            HStack(spacing: 30) {
                // DONE按钮
                Button(action: {
                    gameModel.revealAnswer()
                }) {
                    Text("DONE")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 140, height: 50)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.blue)
                        )
                }
                .disabled(gameModel.showSolution)
                .opacity(gameModel.showSolution ? 0.5 : 1.0)

                // 下一题按钮
                Button(action: {
                    withAnimation {
                        gameModel.generateNewNumbers()
                    }
                }) {
                    Text("下一题")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 140, height: 50)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.green)
                        )
                }
            }
            .padding(.bottom, 60)
        }
        .onAppear {
            gameModel.generateNewNumbers()
        }
    }
}

// 数字卡片组件
struct NumberCard: View {
    let number: Int

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.8)]),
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

#Preview {
    ContentView()
}
