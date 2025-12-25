import SwiftUI

struct SummaryView: View {
    @ObservedObject var gameModel: GameModel

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 25) {
                    // 顶部标题
                    VStack(spacing: 15) {
                        Text(L10n.summaryTitle)
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.primary)

                        // 统计信息
                        HStack(spacing: 40) {
                            StatItem(
                                icon: "checkmark.circle.fill",
                                title: L10n.correct,
                                value: "\(gameModel.correctCount)",
                                color: .green
                            )

                            StatItem(
                                icon: "clock.fill",
                                title: L10n.totalTime,
                                value: gameModel.formattedTotalTime,
                                color: .orange
                            )

                            StatItem(
                                icon: "speedometer",
                                title: L10n.average,
                                value: String(format: "%.0f", gameModel.totalGroupTime / Double(gameModel.questionRecords.count)),
                                color: .blue
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 15)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color(.systemBackground))
                        )
                        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                    }
                    .padding(.top, 20)
                    .padding(.horizontal, 20)

                    // 题目列表
                    VStack(spacing: 15) {
                        ForEach(Array(gameModel.questionRecords.enumerated()), id: \.offset) { index, record in
                            QuestionSummaryCard(
                                index: index + 1,
                                record: record,
                                onTap: {
                                    withAnimation {
                                        gameModel.showQuestionAnswer(at: index)
                                    }
                                }
                            )
                        }
                    }
                    .padding(.horizontal, 20)

                    Spacer(minLength: 100)
                }
            }

            // 答案弹窗
            if let selectedIndex = gameModel.selectedQuestionIndex {
                AnswerModal(
                    record: gameModel.questionRecords[selectedIndex],
                    index: selectedIndex + 1,
                    onClose: {
                        withAnimation {
                            gameModel.closeAnswerModal()
                        }
                    }
                )
                .zIndex(1)
            }

            // 底部按钮
            VStack {
                Spacer()

                Button(action: {
                    withAnimation {
                        gameModel.resetAndStartNewGroup()
                    }
                }) {
                    Text(L10n.playAgain)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color.blue,
                                            Color.purple
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .shadow(color: Color.blue.opacity(0.3), radius: 10, x: 0, y: 5)
                        )
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 40)
            }
        }
    }
}

// 统计项
struct StatItem: View {
    let icon: String
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(color)

            Text(value)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.primary)

            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.secondary)
        }
    }
}

// 题目卡片
struct QuestionSummaryCard: View {
    let index: Int
    let record: QuestionRecord
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 20) {
                // 题号
                Text("\(index)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 50, height: 50)
                    .background(
                        Circle()
                            .fill(record.success ? Color.green : Color.gray)
                    )

                // 数字
                HStack(spacing: 12) {
                    ForEach(record.numbers, id: \.self) { number in
                        Text("\(number)")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.primary)
                            .frame(width: 40, height: 40)
                            .background(
                                Circle()
                                    .fill(Color(.systemGray6))
                            )
                    }
                }

                Spacer()

                // 状态和时间
                VStack(alignment: .trailing, spacing: 5) {
                    HStack(spacing: 6) {
                        Image(systemName: record.success ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .font(.system(size: 16))
                            .foregroundColor(record.success ? .green : .red)

                        Text(record.success ? L10n.success : L10n.giveUp)
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(record.success ? .green : .red)
                    }

                    Text(formatTime(record.time))
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.secondary)
                }

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.secondary)
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color(.systemBackground))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(record.success ? Color.green.opacity(0.3) : Color.gray.opacity(0.2), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }

    private func formatTime(_ time: TimeInterval) -> String {
        let seconds = Int(time)
        let milliseconds = Int((time.truncatingRemainder(dividingBy: 1)) * 100)
        return seconds < 60 ? "\(seconds).\(milliseconds)s" : String(format: "%d:%02d.%02d", seconds / 60, seconds % 60, milliseconds)
    }
}

// 答案弹窗
struct AnswerModal: View {
    let record: QuestionRecord
    let index: Int
    let onClose: () -> Void

    var body: some View {
        ZStack {
            // 背景
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    onClose()
                }

            // 内容
            VStack(spacing: 20) {
                // 标题
                HStack {
                    Text(L10n.question(index))
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.primary)

                    Spacer()

                    Button(action: onClose) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.bottom, 10)

                // 数字
                HStack(spacing: 15) {
                    ForEach(record.numbers, id: \.self) { number in
                        Text("\(number)")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.primary)
                            .frame(width: 50, height: 50)
                            .background(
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
                            )
                            .shadow(color: Color.blue.opacity(0.3), radius: 5, x: 0, y: 2)
                    }
                }
                .padding(.vertical, 10)

                // 答案
                VStack(alignment: .leading, spacing: 12) {
                    Text(L10n.referenceSolutions)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.secondary)

                    ForEach(Array(record.solutions.enumerated()), id: \.offset) { index, solution in
                        HStack(spacing: 8) {
                            Text("\(index + 1).")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.secondary)
                                .frame(width: 25, alignment: .trailing)

                            Text(solution)
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(.primary)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.green.opacity(0.1))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.green.opacity(0.3), lineWidth: 1)
                        )
                    }
                }
                .padding(.horizontal, 10)

                // 统计信息
                HStack(spacing: 30) {
                    HStack(spacing: 8) {
                        Image(systemName: record.success ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .font(.system(size: 18))
                            .foregroundColor(record.success ? .green : .red)

                        Text(record.success ? L10n.success : L10n.giveUp)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(record.success ? .green : .red)
                    }

                    Spacer()

                    HStack(spacing: 6) {
                        Image(systemName: "clock.fill")
                            .font(.system(size: 16))
                            .foregroundColor(.orange)

                        Text(formatTime(record.time))
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.primary)
                    }
                }
                .padding(.top, 10)
            }
            .padding(25)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.systemBackground))
                    .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
            )
            .padding(.horizontal, 40)
        }
    }

    private func formatTime(_ time: TimeInterval) -> String {
        let seconds = Int(time)
        let milliseconds = Int((time.truncatingRemainder(dividingBy: 1)) * 100)
        return seconds < 60 ? "\(seconds).\(milliseconds)s" : String(format: "%d:%02d.%02d", seconds / 60, seconds % 60, milliseconds)
    }
}

#Preview {
    SummaryView(gameModel: GameModel())
}
