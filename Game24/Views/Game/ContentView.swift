import SwiftUI

struct ContentView: View {
    @StateObject private var gameModel = GameModel()

    var body: some View {
        Group {
            if gameModel.gameState == .notStarted {
                StartView {
                    withAnimation {
                        gameModel.startGame()
                    }
                }
            } else if gameModel.gameState == .playing {
                GameView(gameModel: gameModel)
            } else if gameModel.gameState == .summary {
                SummaryView(gameModel: gameModel)
            }
        }
    }
}

// MARK: - Game View
struct GameView: View {
    @ObservedObject var gameModel: GameModel

    var body: some View {
        VStack(spacing: 30) {
            titleView
            progressHeader
            numbersDisplay
            Spacer()
            TimerDisplay(formattedTime: gameModel.formattedTime)
            Spacer()
            GameControls(
                onDone: {
                    withAnimation {
                        gameModel.markAsSuccess()
                    }
                },
                onNext: {
                    withAnimation {
                        gameModel.nextQuestion()
                    }
                }
            )
        }
    }

    private var titleView: some View {
        Text(L10n.appTitle)
            .font(.largeTitle)
            .fontWeight(.bold)
            .padding(.top, 50)
    }

    private var progressHeader: some View {
        ProgressHeader(
            currentIndex: gameModel.currentQuestionIndex,
            totalQuestions: 8,
            totalTime: gameModel.formattedTotalTime,
            correctCount: gameModel.correctCount
        )
        .padding(.horizontal, 20)
    }

    private var numbersDisplay: some View {
        HStack(spacing: 20) {
            ForEach(0..<4, id: \.self) { index in
                if index < gameModel.numbers.count {
                    NumberCard(number: gameModel.numbers[index])
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
