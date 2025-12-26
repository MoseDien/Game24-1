import SwiftUI

struct ProgressHeader: View {
    let currentIndex: Int
    let totalQuestions: Int
    let totalTime: String
    let correctCount: Int

    var body: some View {
        HStack(spacing: 0) {
            progressIndicator
            totalTimeIndicator
            scoreIndicator
        }
        .padding(.horizontal, 25)
        .padding(.vertical, 12)
        .background(headerBackground)
    }

    private var progressIndicator: some View {
        HStack(spacing: 6) {
            Image(systemName: "number.circle.fill")
                .font(.system(size: 16))
                .foregroundColor(.blue)
            Text(L10n.progress(currentIndex, totalQuestions))
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var totalTimeIndicator: some View {
        HStack(spacing: 6) {
            Image(systemName: "clock.fill")
                .font(.system(size: 16))
                .foregroundColor(.orange)
            Text(totalTime)
                .font(.system(size: 15, weight: .semibold, design: .monospaced))
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private var scoreIndicator: some View {
        HStack(spacing: 6) {
            Text("✓ \(correctCount)")
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.green)
            Text("/ \(totalQuestions)")
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }

    private var headerBackground: some View {
        RoundedRectangle(cornerRadius: 15)
            .fill(Color(.systemGray6))
    }
}
