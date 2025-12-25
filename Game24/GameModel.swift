import Foundation

// 用于存储数值和对应表达式的结构
struct Expression {
    let value: Double
    let expr: String
}

class GameModel: ObservableObject {
    @Published var numbers: [Int] = []
    @Published var solution: String = ""
    @Published var hasSolution: Bool = false
    @Published var elapsedTime: TimeInterval = 0
    @Published var showSolution: Bool = false

    private var timer: Timer?
    private var startTime: Date?

    // 生成新的4个数字（确保有解）
    func generateNewNumbers() {
        showSolution = false
        solution = ""

        // 不断生成直到找到有解的组合
        repeat {
            numbers = (0..<4).map { _ in Int.random(in: 1...13) }
            let result = solve24(numbers: numbers)
            hasSolution = result != nil
            solution = result ?? "无答案"
        } while !hasSolution

        startTimer()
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

    // 24点求解算法
    private func solve24(numbers: [Int]) -> String? {
        // 将数字转换为Expression数组
        var expressions: [Expression] = numbers.map { Expression(value: Double($0), expr: "\($0)") }

        return solveRecursive(expressions: &expressions)
    }

    private func solveRecursive(expressions: inout [Expression]) -> String? {
        // 如果只剩一个表达式，检查是否等于24
        if expressions.count == 1 {
            if abs(expressions[0].value - 24) < 0.0001 {
                return expressions[0].expr
            }
            return nil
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
                if let result = solveRecursive(expressions: &newExpr) {
                    return result
                }

                // 减法
                newExpr = remaining + [Expression(value: a.value - b.value, expr: "(\(a.expr) - \(b.expr))")]
                if let result = solveRecursive(expressions: &newExpr) {
                    return result
                }

                // 乘法
                newExpr = remaining + [Expression(value: a.value * b.value, expr: "(\(a.expr) × \(b.expr))")]
                if let result = solveRecursive(expressions: &newExpr) {
                    return result
                }

                // 除法
                if abs(b.value) > 0.0001 {
                    newExpr = remaining + [Expression(value: a.value / b.value, expr: "(\(a.expr) ÷ \(b.expr))")]
                    if let result = solveRecursive(expressions: &newExpr) {
                        return result
                    }
                }
            }
        }

        return nil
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
