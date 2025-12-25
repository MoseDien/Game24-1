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

class GameModel: ObservableObject {
    @Published var numbers: [Int] = []
    @Published var solutions: [String] = []
    @Published var hasSolution: Bool = false
    @Published var elapsedTime: TimeInterval = 0
    @Published var showSolution: Bool = false
    @Published var userFeedback: UserFeedback = .none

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

    deinit {
        stopTimer()
    }
}
