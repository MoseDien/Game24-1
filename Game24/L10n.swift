import Foundation
import SwiftUI

// MARK: - Localization Extension
extension String {
    /// Returns localized string
    var localized: String {
        return NSLocalizedString(self, tableName: nil, bundle: Bundle.main, value: self, comment: "")
    }
}

// MARK: - Localized Strings
enum L10n {
    // App
    static let appTitle = "app.title".localized
    static let appSubtitle = "app.subtitle".localized

    // Start Screen
    static let eightQuestions = "start.eightQuestions".localized
    static let eightQuestionsDesc = "start.eightQuestionsDesc".localized
    static let timedChallenge = "start.timedChallenge".localized
    static let timedChallengeDesc = "start.timedChallengeDesc".localized
    static let performanceRating = "start.performanceRating".localized
    static let performanceRatingDesc = "start.performanceRatingDesc".localized
    static let hint = "start.hint".localized
    static let startButton = "start.button".localized

    // Game Screen
    static let time = "game.time".localized
    static let done = "game.done".localized
    static let next = "game.next".localized
    static func progress(_ current: Int, _ total: Int) -> String {
        return String(format: "game.progress".localized, current, total)
    }

    // Summary Screen
    static let summaryTitle = "summary.title".localized
    static let correct = "summary.correct".localized
    static let totalTime = "summary.totalTime".localized
    static let average = "summary.average".localized
    static let success = "summary.success".localized
    static let giveUp = "summary.giveUp".localized
    static let playAgain = "summary.playAgain".localized
    static func question(_ num: Int) -> String {
        return String(format: "summary.question".localized, num)
    }
    static let referenceSolutions = "summary.reference".localized

    // Performance Ratings
    static let excellent = "rating.excellent".localized
    static let good = "rating.good".localized
    static let pass = "rating.pass".localized
    static let keepTrying = "rating.keepTrying".localized
}
