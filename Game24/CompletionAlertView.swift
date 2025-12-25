import SwiftUI

struct CompletionAlertView: View {
    let performance: PerformanceRating
    let correctCount: Int
    let totalTime: TimeInterval
    let onContinue: () -> Void

    var body: some View {
        ZStack {
            // 背景遮罩
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    // 点击背景不关闭
                }

            // 弹窗内容
            VStack(spacing: 25) {
                // 图标
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: iconColors),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 100, height: 100)

                    Image(systemName: iconName)
                        .font(.system(size: 50))
                        .foregroundColor(.white)
                }
                .shadow(color: iconColors.first?.opacity(0.5) ?? .clear, radius: 10, x: 0, y: 5)

                // 标题
                Text(title)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.primary)

                // 统计信息
                VStack(spacing: 15) {
                    StatRow(icon: "checkmark.circle.fill", label: "答对题目", value: "\(correctCount)/8", color: .green)
                    StatRow(icon: "clock.fill", label: "总用时", value: formattedTime, color: .orange)
                }
                .padding(.vertical, 10)

                // 鼓励语
                Text(encouragementMessage)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                // 继续按钮
                Button(action: onContinue) {
                    Text(buttonTitle)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: buttonColors),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                        )
                }
                .padding(.horizontal)
            }
            .padding(30)
            .background(
                RoundedRectangle(cornerRadius: 25)
                    .fill(Color(.systemBackground))
                    .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
            )
            .padding(.horizontal, 40)
        }
    }

    private var iconName: String {
        switch performance {
        case .excellent:
            return "trophy.fill"
        case .good:
            return "star.fill"
        case .keepTrying:
            return "heart.fill"
        }
    }

    private var iconColors: [Color] {
        switch performance {
        case .excellent:
            return [Color.yellow, Color.orange]
        case .good:
            return [Color.blue, Color.purple]
        case .keepTrying:
            return [Color.pink, Color.red]
        }
    }

    private var title: String {
        switch performance {
        case .excellent:
            return "太棒了！"
        case .good:
            return "做得好！"
        case .keepTrying:
            return "继续加油！"
        }
    }

    private var encouragementMessage: String {
        switch performance {
        case .excellent:
            return "你的速度和准确率都非常出色！继续保持这个状态！"
        case .good:
            return "表现不错！再练习一下，挑战更高的目标吧！"
        case .keepTrying:
            return "别灰心，多练习几次就会越来越熟练！加油！"
        }
    }

    private var buttonTitle: String {
        switch performance {
        case .excellent:
            return "再接再厉"
        case .good:
            return "继续挑战"
        case .keepTrying:
            return "再试一次"
        }
    }

    private var buttonColors: [Color] {
        switch performance {
        case .excellent:
            return [Color.yellow, Color.orange]
        case .good:
            return [Color.blue, Color.purple]
        case .keepTrying:
            return [Color.pink, Color.red]
        }
    }

    private var formattedTime: String {
        let minutes = Int(totalTime) / 60
        let seconds = Int(totalTime) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct StatRow: View {
    let icon: String
    let label: String
    let value: String
    let color: Color

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 30)

            Text(label)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.primary)

            Spacer()

            Text(value)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(color)
        }
        .padding(.horizontal, 20)
    }
}
