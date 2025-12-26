import SwiftUI

struct QuestionSummaryCard: View {
    let index: Int
    let record: QuestionRecord
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 20) {
                // 题号
                Text("\(index)")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 50, height: 50)
                    .background(
                        Circle()
                            .fill(record.success ? Color.green : Color.gray)
                    )

                // 数字
                numbersView

                Spacer()

                // 状态和时间
                statusAndTimeView

                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.secondary)
            }
            .padding(20)
            .background(cardBackground)
        }
        .buttonStyle(PlainButtonStyle())
    }

    private var numbersView: some View {
        HStack(spacing: 12) {
            ForEach(record.numbers, id: \.self) { number in
                Text("\(number)")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.primary)
                    .frame(width: 40, height: 40)
                    .background(
                        Circle()
                            .fill(Color(.systemGray6))
                    )
            }
        }
    }

    private var statusAndTimeView: some View {
        VStack(alignment: .trailing, spacing: 5) {
            HStack(spacing: 6) {
                Image(systemName: record.success ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.system(size: 16))
                    .foregroundColor(record.success ? .green : .red)

                Text(record.success ? L10n.success : L10n.giveUp)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(record.success ? .green : .red)
            }

            Text(formatTime(record.time))
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.secondary)
        }
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 15)
            .fill(Color(.systemBackground))
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(record.success ? Color.green.opacity(0.3) : Color.gray.opacity(0.2), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
    }

    private func formatTime(_ time: TimeInterval) -> String {
        let seconds = Int(time)
        let milliseconds = Int((time.truncatingRemainder(dividingBy: 1)) * 100)
        return seconds < 60 ? "\(seconds).\(milliseconds)s" : String(format: "%d:%02d.%02d", seconds / 60, seconds % 60, milliseconds)
    }
}
