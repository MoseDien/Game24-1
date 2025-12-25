import SwiftUI

struct ContentView: View {
    @StateObject private var gameModel = GameModel()

    var body: some View {
        Group {
            if gameModel.gameState == .notStarted {
                // 显示开始页面
                StartView {
                    withAnimation {
                        gameModel.startGame()
                    }
                }
            } else if gameModel.gameState == .playing {
                // 显示游戏界面
                GameView(gameModel: gameModel)
            } else if gameModel.gameState == .summary {
                // 显示总结页面
                SummaryView(gameModel: gameModel)
            }
        }
    }
}

// 游戏主界面
struct GameView: View {
    @ObservedObject var gameModel: GameModel

    var body: some View {
        VStack(spacing: 30) {
            // 顶部标题
            Text(L10n.appTitle)
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 50)

            // 进度信息栏
            HStack(spacing: 0) {
                // 左边：题目进度
                HStack(spacing: 6) {
                    Image(systemName: "number.circle.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.blue)
                    Text(L10n.progress(gameModel.currentQuestionIndex, 8))
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.primary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // 中间：总时间
                HStack(spacing: 6) {
                    Image(systemName: "clock.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.orange)
                    Text(gameModel.formattedTotalTime)
                        .font(.system(size: 15, weight: .semibold, design: .monospaced))
                        .foregroundColor(.primary)
                }
                .frame(maxWidth: .infinity, alignment: .center)

                // 右边：答对数量
                HStack(spacing: 6) {
                    Text("✓ \(gameModel.correctCount)")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(.green)
                    Text("/ 8")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .padding(.horizontal, 25)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color(.systemGray6))
            )
            .padding(.horizontal, 20)

            // 显示4个数字
            HStack(spacing: 20) {
                ForEach(0..<4, id: \.self) { index in
                    if index < gameModel.numbers.count {
                        NumberCard(number: gameModel.numbers[index])
                    }
                }
            }

            Spacer()

            // 中间：计时器
            VStack(spacing: 10) {
                Text(L10n.time)
                    .font(.headline)
                    .foregroundColor(.secondary)

                Text(gameModel.formattedTime)
                    .font(.system(size: 48, weight: .bold, design: .monospaced))
                    .foregroundColor(.primary)
            }

            Spacer()

            // 底部：两个按钮
            HStack(spacing: 30) {
                // DONE按钮 - 成功完成
                Button(action: {
                    withAnimation {
                        gameModel.markAsSuccess()
                    }
                }) {
                    Text(L10n.done)
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 140, height: 50)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.green)
                        )
                }

                // 下一题按钮 - 放弃
                Button(action: {
                    withAnimation {
                        gameModel.nextQuestion()
                    }
                }) {
                    Text(L10n.next)
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 140, height: 50)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.gray)
                        )
                }
            }
            .padding(.bottom, 60)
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

// 拇指按钮组件
struct ThumbButton: View {
    let icon: String
    let color: Color
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundColor(isSelected ? .white : color)
                .frame(width: 50, height: 50)
                .background(
                    Circle()
                        .fill(color)
                )
                .overlay(
                    Circle()
                        .stroke(Color.white, lineWidth: 2)
                )
                .shadow(color: color.opacity(0.5), radius: isSelected ? 8 : 4, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ContentView()
}
