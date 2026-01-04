import SwiftUI

struct AnswerModal: View {
    let record: QuestionRecord
    let index: Int
    let onClose: () -> Void

    var body: some View {
        ZStack {
            backgroundOverlay
            modalContent
        }
    }

    private var backgroundOverlay: some View {
        Color.black.opacity(0.4)
            .ignoresSafeArea()
            .onTapGesture {
                onClose()
            }
    }

    private var modalContent: some View {
        VStack(spacing: 20) {
            headerSection
            numbersSection
            solutionsSection
            statisticsSection
        }
        .padding(25)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
        )
        .padding(.horizontal, 40)
    }

    private var headerSection: some View {
        HStack {
            Text(L10n.question(index))
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.primary)

            Spacer()

            Button(action: onClose) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 28))
                    .foregroundColor(.secondary)
            }
        }
        .padding(.bottom, 10)
    }

    private var numbersSection: some View {
        HStack(spacing: 15) {
            ForEach(record.numbers, id: \.self) { number in
                Text("\(number)")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.primary)
                    .frame(width: 50, height: 50)
                    .background(
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.blue.opacity(0.8),
                                        Color.purple.opacity(0.8)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                    )
                    .shadow(color: Color.blue.opacity(0.3), radius: 5, x: 0, y: 2)
            }
        }
        .padding(.vertical, 10)
    }

    private var solutionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L10n.referenceSolutions)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.secondary)

            ForEach(Array(uniqueSolutions.enumerated()), id: \.offset) { index, solution in
                solutionRow(index: index, solution: solution)
            }
        }
        .padding(.horizontal, 10)
    }

    private var uniqueSolutions: [String] {
        Array(Set(record.solutions)).sorted()
    }

    private func solutionRow(index: Int, solution: String) -> some View {
        HStack(spacing: 8) {
            Text("\(index + 1).")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.secondary)
                .frame(width: 25, alignment: .trailing)

            Text(solution)
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.primary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.green.opacity(0.1))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.green.opacity(0.3), lineWidth: 1)
        )
    }

    private var statisticsSection: some View {
        HStack(spacing: 30) {
            statusIndicator
            Spacer()
            timeIndicator
        }
        .padding(.top, 10)
    }

    private var statusIndicator: some View {
        HStack(spacing: 8) {
            Image(systemName: record.success ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 18))
                .foregroundColor(record.success ? .green : .red)

            Text(record.success ? L10n.success : L10n.giveUp)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(record.success ? .green : .red)
        }
    }

    private var timeIndicator: some View {
        HStack(spacing: 6) {
            Image(systemName: "clock.fill")
                .font(.system(size: 16))
                .foregroundColor(.orange)

            Text(formatTime(record.time))
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.primary)
        }
    }

    private func formatTime(_ time: TimeInterval) -> String {
        let seconds = Int(time)
        let milliseconds = Int((time.truncatingRemainder(dividingBy: 1)) * 100)
        return seconds < 60 ? "\(seconds).\(milliseconds)s" : String(format: "%d:%02d.%02d", seconds / 60, seconds % 60, milliseconds)
    }
}
