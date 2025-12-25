import Foundation

// 用于存储数值和对应表达式的结构
struct Expression {
    let value: Double
    let expr: String
}

// 用户反馈状态
enum UserFeedback {
    case none
    case success
    case failed
}

// 成绩等级
enum PerformanceRating {
    case excellent  // 优秀：时间<2分钟，答对>5题
    case good       // 良好：答对>=4题
    case keepTrying // 加油：答对<4题
}

// 游戏状态
enum GameState {
    case notStarted  // 未开始
    case playing     // 进行中
    case summary     // 总结页面
}

// 题目记录
struct QuestionRecord {
    let numbers: [Int]
    let time: TimeInterval
    let success: Bool
    let solutions: [String]
}

class GameModel: ObservableObject {
    @Published var numbers: [Int] = []
    @Published var solutions: [String] = []
    @Published var hasSolution: Bool = false
    @Published var elapsedTime: TimeInterval = 0
    @Published var showSolution: Bool = false
    @Published var userFeedback: UserFeedback = .none

    // 题目组相关
    @Published var currentQuestionIndex: Int = 1
    @Published var totalGroupTime: TimeInterval = 0
    @Published var correctCount: Int = 0
    @Published var showCompletionAlert: Bool = false
    @Published var currentPerformance: PerformanceRating = .keepTrying
    @Published var gameState: GameState = .notStarted
    @Published var questionRecords: [QuestionRecord] = []
    @Published var selectedQuestionIndex: Int? = nil
    private let questionsPerGroup = 8

    private var timer: Timer?
    private var startTime: Date?

    // 生成新的4个数字（确保有解）
    func generateNewNumbers() {
        showSolution = false
        solutions = []
        userFeedback = .none

        // 不断生成直到找到有解的组合
        repeat {
            numbers = (0..<4).map { _ in Int.random(in: 1...13) }
            solutions = findAllSolutions(numbers: numbers)
            hasSolution = !solutions.isEmpty
        } while !hasSolution

        startTimer()
    }

    // 下一题
    func nextQuestion() {
        // 记录当前题目（放弃，算失败）
        let record = QuestionRecord(
            numbers: numbers,
            time: elapsedTime,
            success: false,
            solutions: solutions
        )
        questionRecords.append(record)
        totalGroupTime += elapsedTime

        // 检查是否完成一组
        if currentQuestionIndex >= questionsPerGroup {
            // 评估成绩
            currentPerformance = evaluatePerformance()

            // 显示总结页面
            gameState = .summary
        } else {
            currentQuestionIndex += 1
            generateNewNumbers()
        }
    }

    // DONE - 成功完成
    func markAsSuccess() {
        // 记录当前题目（成功）
        let record = QuestionRecord(
            numbers: numbers,
            time: elapsedTime,
            success: true,
            solutions: solutions
        )
        questionRecords.append(record)
        totalGroupTime += elapsedTime
        correctCount += 1

        // 检查是否完成一组
        if currentQuestionIndex >= questionsPerGroup {
            // 评估成绩
            currentPerformance = evaluatePerformance()

            // 显示总结页面
            gameState = .summary
        } else {
            currentQuestionIndex += 1
            generateNewNumbers()
        }
    }

    // 显示题目答案
    func showQuestionAnswer(at index: Int) {
        selectedQuestionIndex = index
    }

    // 关闭答案弹窗
    func closeAnswerModal() {
        selectedQuestionIndex = nil
    }

    // 评估成绩
    private func evaluatePerformance() -> PerformanceRating {
        let timeInMinutes = totalGroupTime / 60.0

        // 优秀：时间<2分钟 且 答对>5题
        if timeInMinutes < 2.0 && correctCount > 5 {
            return .excellent
        }
        // 良好：答对>=4题
        else if correctCount >= 4 {
            return .good
        }
        // 加油：答对<4题
        else {
            return .keepTrying
        }
    }

    // 重置并开始新的一组
    func resetAndStartNewGroup() {
        currentQuestionIndex = 1
        correctCount = 0
        totalGroupTime = 0
        questionRecords = []
        showCompletionAlert = false
        selectedQuestionIndex = nil
        gameState = .playing
        generateNewNumbers()
    }

    // 开始游戏
    func startGame() {
        gameState = .playing
        generateNewNumbers()
    }

    // 设置用户反馈
    func setFeedback(_ feedback: UserFeedback) {
        userFeedback = feedback
        stopTimer()
    }

    // 启动计时器
    private func startTimer() {
        stopTimer()
        startTime = Date()
        elapsedTime = 0

        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self, let start = self.startTime else { return }
            self.elapsedTime = Date().timeIntervalSince(start)
        }
    }

    // 停止计时器
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    // 显示答案
    func revealAnswer() {
        showSolution = true
        stopTimer()
    }

    // 查找所有可能的解（最多返回前3个）
    private func findAllSolutions(numbers: [Int]) -> [String] {
        // 将数字转换为Expression数组
        var expressions: [Expression] = numbers.map { Expression(value: Double($0), expr: "\($0)") }

        var allSolutions: Set<String> = []
        findAllSolutionsRecursive(expressions: &expressions, solutions: &allSolutions)

        // 返回前3个解
        return Array(allSolutions).prefix(3).sorted()
    }

    private func findAllSolutionsRecursive(expressions: inout [Expression], solutions: inout Set<String>) {
        // 如果只剩一个表达式，检查是否等于24
        if expressions.count == 1 {
            if abs(expressions[0].value - 24) < 0.0001 {
                solutions.insert(expressions[0].expr)
            }
            return
        }

        // 如果已经找到3个解，停止搜索
        if solutions.count >= 3 {
            return
        }

        // 尝试所有两两组合
        for i in 0..<expressions.count {
            for j in 0..<expressions.count where i != j {
                var remaining: [Expression] = []
                for k in 0..<expressions.count where k != i && k != j {
                    remaining.append(expressions[k])
                }

                let a = expressions[i]
                let b = expressions[j]

                // 加法
                var newExpr = remaining + [Expression(value: a.value + b.value, expr: "(\(a.expr) + \(b.expr))")]
                findAllSolutionsRecursive(expressions: &newExpr, solutions: &solutions)

                // 减法
                newExpr = remaining + [Expression(value: a.value - b.value, expr: "(\(a.expr) - \(b.expr))")]
                findAllSolutionsRecursive(expressions: &newExpr, solutions: &solutions)

                // 乘法
                newExpr = remaining + [Expression(value: a.value * b.value, expr: "(\(a.expr) × \(b.expr))")]
                findAllSolutionsRecursive(expressions: &newExpr, solutions: &solutions)

                // 除法
                if abs(b.value) > 0.0001 {
                    newExpr = remaining + [Expression(value: a.value / b.value, expr: "(\(a.expr) ÷ \(b.expr))")]
                    findAllSolutionsRecursive(expressions: &newExpr, solutions: &solutions)
                }
            }
        }
    }

    // 获取格式化的时间字符串
    var formattedTime: String {
        let minutes = Int(elapsedTime) / 60
        let seconds = Int(elapsedTime) % 60
        let milliseconds = Int((elapsedTime.truncatingRemainder(dividingBy: 1)) * 100)
        return String(format: "%02d:%02d.%02d", minutes, seconds, milliseconds)
    }

    // 获取格式化的总时间字符串
    var formattedTotalTime: String {
        let minutes = Int(totalGroupTime) / 60
        let seconds = Int(totalGroupTime) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    // 获取进度文本
    var progressText: String {
        return "第 \(currentQuestionIndex)/\(questionsPerGroup) 题"
    }

    deinit {
        stopTimer()
    }
}
