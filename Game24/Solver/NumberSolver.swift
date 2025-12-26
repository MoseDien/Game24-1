import Foundation

class NumberSolver {
    /// 查找所有可能的解（最多返回前3个）
    static func findAllSolutions(numbers: [Int]) -> [String] {
        var expressions: [Expression] = numbers.map { Expression(value: Double($0), expr: "\($0)") }
        var allSolutions: Set<String> = []
        findAllSolutionsRecursive(expressions: &expressions, solutions: &allSolutions)
        return Array(allSolutions).prefix(3).sorted()
    }

    /// 递归查找所有解
    private static func findAllSolutionsRecursive(expressions: inout [Expression], solutions: inout Set<String>) {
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
                tryOperation(&remaining, &expressions, &solutions, a, b, +, "+")

                // 减法
                trySubtraction(&remaining, &expressions, &solutions, a, b)

                // 乘法
                tryOperation(&remaining, &expressions, &solutions, a, b, *, "×")

                // 除法
                tryDivision(&remaining, &expressions, &solutions, a, b)
            }
        }
    }

    private static func tryOperation(
        _ remaining: inout [Expression],
        _ expressions: inout [Expression],
        _ solutions: inout Set<String>,
        _ a: Expression,
        _ b: Expression,
        _ operation: (Double, Double) -> Double,
        _ symbol: String
    ) {
        var newExpr = remaining + [Expression(value: operation(a.value, b.value), expr: "(\(a.expr) \(symbol) \(b.expr))")]
        findAllSolutionsRecursive(expressions: &newExpr, solutions: &solutions)
    }

    private static func trySubtraction(
        _ remaining: inout [Expression],
        _ expressions: inout [Expression],
        _ solutions: inout Set<String>,
        _ a: Expression,
        _ b: Expression
    ) {
        var newExpr = remaining + [Expression(value: a.value - b.value, expr: "(\(a.expr) - \(b.expr))")]
        findAllSolutionsRecursive(expressions: &newExpr, solutions: &solutions)
    }

    private static func tryDivision(
        _ remaining: inout [Expression],
        _ expressions: inout [Expression],
        _ solutions: inout Set<String>,
        _ a: Expression,
        _ b: Expression
    ) {
        if abs(b.value) > 0.0001 {
            var newExpr = remaining + [Expression(value: a.value / b.value, expr: "(\(a.expr) ÷ \(b.expr))")]
            findAllSolutionsRecursive(expressions: &newExpr, solutions: &solutions)
        }
    }
}
