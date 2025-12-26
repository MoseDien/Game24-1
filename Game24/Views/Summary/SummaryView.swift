import SwiftUI

struct SummaryView: View {
    @ObservedObject var gameModel: GameModel

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            mainContent

            answerModalOverlay
            playAgainButton
            confettiOverlay
        }
    }

    private var mainContent: some View {
        ScrollView {
            VStack(spacing: 25) {
                titleSection
                questionListSection
                Spacer(minLength: 100)
            }
        }
    }

    private var titleSection: some View {
        VStack(spacing: 15) {
            Text(L10n.summaryTitle)
                .font(.system(size: 32, weight: .bold))
                .foregroundColor(.primary)

            statisticsRow
        }
        .padding(.top, 20)
        .padding(.horizontal, 20)
    }

    private var statisticsRow: some View {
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

    private var questionListSection: some View {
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
    }

    @ViewBuilder
    private var answerModalOverlay: some View {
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
    }

    private var playAgainButton: some View {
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

    private var confettiOverlay: some View {
        Group {
            if confettiIntensity > 0 {
                ConfettiView(intensity: confettiIntensity)
                    .ignoresSafeArea()
                    .allowsHitTesting(false)
            }
        }
    }

    private var confettiIntensity: Int {
        switch gameModel.correctCount {
        case 6:
            return 30
        case 7:
            return 50
        case 8:
            return 80
        default:
            return 0
        }
    }
}

#Preview {
    SummaryView(gameModel: GameModel())
}
