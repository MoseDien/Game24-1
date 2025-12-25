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
            } else {
                // 显示游戏界面
                GameView(gameModel: gameModel)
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
            Text("24点挑战")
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
                    Text(gameModel.progressText)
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
                HStack(spacing: 20) {
                    // 左侧：参考答案列表
                    VStack(alignment: .leading, spacing: 12) {
                        Text("参考答案")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.secondary)

                        if !gameModel.solutions.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(Array(gameModel.solutions.enumerated()), id: \.offset) { index, solution in
                                    HStack(spacing: 8) {
                                        Text("\(index + 1).")
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(.secondary)
                                            .frame(width: 25, alignment: .trailing)

                                        Text(solution)
                                            .font(.system(size: 18, weight: .medium, design: .rounded))
                                            .foregroundColor(.primary)
                                            .lineLimit(nil)
                                            .multilineTextAlignment(.leading)
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 10)
                                    .background(
                                        RoundedRectangle(cornerRadius: 10)
                                            .fill(
                                                LinearGradient(
                                                    gradient: Gradient(colors: [
                                                        Color.green.opacity(0.15),
                                                        Color.green.opacity(0.08)
                                                    ]),
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                )
                                            )
                                            .shadow(color: Color.green.opacity(0.2), radius: 2, x: 0, y: 1)
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color.green.opacity(0.3), lineWidth: 1)
                                    )
                                }
                            }
                        } else {
                            Text("无答案")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.red)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.red.opacity(0.1))
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.red.opacity(0.3), lineWidth: 1)
                                )
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    // 右侧：拇指按钮（垂直排列）
                    VStack(spacing: 12) {
                        ThumbButton(
                            icon: "hand.thumbsup.fill",
                            color: gameModel.userFeedback == .success ? Color.green : Color.gray.opacity(0.3),
                            isSelected: gameModel.userFeedback == .success
                        ) {
                            gameModel.setFeedback(.success)
                        }

                        ThumbButton(
                            icon: "hand.thumbsdown.fill",
                            color: gameModel.userFeedback == .failed ? Color.red : Color.gray.opacity(0.3),
                            isSelected: gameModel.userFeedback == .failed
                        ) {
                            gameModel.setFeedback(.failed)
                        }
                    }
                }
                .padding(.horizontal, 20)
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
                        gameModel.nextQuestion()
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
        .overlay(
            Group {
                if gameModel.showCompletionAlert {
                    if gameModel.currentPerformance == .excellent {
                        // Confetti 效果 + 弹窗
                        ZStack {
                            // 弹窗在底层
                            CompletionAlertView(
                                performance: gameModel.currentPerformance,
                                correctCount: gameModel.correctCount,
                                totalTime: gameModel.totalGroupTime
                            ) {
                                withAnimation {
                                    gameModel.resetAndStartNewGroup()
                                }
                            }
                            .zIndex(0)

                            // Confetti 在上层
                            ConfettiView()
                                .zIndex(1)
                                .allowsHitTesting(false)
                        }
                    } else {
                        // 只显示弹窗
                        CompletionAlertView(
                            performance: gameModel.currentPerformance,
                            correctCount: gameModel.correctCount,
                            totalTime: gameModel.totalGroupTime
                        ) {
                            withAnimation {
                                gameModel.resetAndStartNewGroup()
                            }
                        }
                    }
                }
            }
        )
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
