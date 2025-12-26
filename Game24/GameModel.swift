import Foundation

class GameModel: ObservableObject {
    // MARK: - Published Properties
    @Published var numbers: [Int] = []
    @Published var solutions: [String] = []
    @Published var elapsedTime: TimeInterval = 0
    @Published var currentQuestionIndex: Int = 1
    @Published var totalGroupTime: TimeInterval = 0
    @Published var correctCount: Int = 0
    @Published var currentPerformance: PerformanceRating = .keepTrying
    @Published var gameState: GameState = .notStarted
    @Published var questionRecords: [QuestionRecord] = []
    @Published var selectedQuestionIndex: Int? = nil

    // MARK: - Constants
    private let questionsPerGroup = 8

    // MARK: - Timer
    private var timer: Timer?
    private var startTime: Date?

    // MARK: - Game Flow
    func startGame() {
        gameState = .playing
        generateNewNumbers()
    }

    func generateNewNumbers() {
        solutions = []
        repeat {
            numbers = (0..<4).map { _ in Int.random(in: 1...13) }
            solutions = NumberSolver.findAllSolutions(numbers: numbers)
        } while solutions.isEmpty
        startTimer()
    }

    func markAsSuccess() {
        recordQuestion(success: true)
        proceedToNext()
    }

    func nextQuestion() {
        recordQuestion(success: false)
        proceedToNext()
    }

    func resetAndStartNewGroup() {
        currentQuestionIndex = 1
        correctCount = 0
        totalGroupTime = 0
        questionRecords = []
        selectedQuestionIndex = nil
        gameState = .playing
        generateNewNumbers()
    }

    // MARK: - Question Management
    private func recordQuestion(success: Bool) {
        let record = QuestionRecord(
            numbers: numbers,
            time: elapsedTime,
            success: success,
            solutions: solutions
        )
        questionRecords.append(record)
        totalGroupTime += elapsedTime
        if success {
            correctCount += 1
        }
    }

    private func proceedToNext() {
        if currentQuestionIndex >= questionsPerGroup {
            currentPerformance = evaluatePerformance()
            gameState = .summary
        } else {
            currentQuestionIndex += 1
            generateNewNumbers()
        }
    }

    func showQuestionAnswer(at index: Int) {
        selectedQuestionIndex = index
    }

    func closeAnswerModal() {
        selectedQuestionIndex = nil
    }

    // MARK: - Performance Evaluation
    private func evaluatePerformance() -> PerformanceRating {
        let timeInMinutes = totalGroupTime / 60.0

        if timeInMinutes < 2.0 && correctCount > 5 {
            return .excellent
        } else if correctCount >= 4 {
            return .good
        } else {
            return .keepTrying
        }
    }

    // MARK: - Timer Management
    private func startTimer() {
        stopTimer()
        startTime = Date()
        elapsedTime = 0

        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self, let start = self.startTime else { return }
            self.elapsedTime = Date().timeIntervalSince(start)
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    // MARK: - Formatted Time
    var formattedTime: String {
        let minutes = Int(elapsedTime) / 60
        let seconds = Int(elapsedTime) % 60
        let milliseconds = Int((elapsedTime.truncatingRemainder(dividingBy: 1)) * 100)
        return String(format: "%02d:%02d.%02d", minutes, seconds, milliseconds)
    }

    var formattedTotalTime: String {
        let minutes = Int(totalGroupTime) / 60
        let seconds = Int(totalGroupTime) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    deinit {
        stopTimer()
    }
}
