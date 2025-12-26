import Foundation

// MARK: - Expression
struct Expression {
    let value: Double
    let expr: String
}

// MARK: - Performance Rating
enum PerformanceRating {
    case excellent  // 优秀：时间<2分钟，答对>5题
    case good       // 良好：答对>=4题
    case keepTrying // 加油：答对<4题
}

// MARK: - Game State
enum GameState {
    case notStarted  // 未开始
    case playing     // 进行中
    case summary     // 总结页面
}

// MARK: - Question Record
struct QuestionRecord {
    let numbers: [Int]
    let time: TimeInterval
    let success: Bool
    let solutions: [String]
}
