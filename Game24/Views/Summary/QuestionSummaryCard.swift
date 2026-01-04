import SwiftUI

struct QuestionSummaryCard: View {
    let index: Int
    let record: QuestionRecord
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 0) {
                // 题号（用颜色表示对错）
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

                // 时间（右下角）
                Text(formatTime(record.time))
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.secondary)
            }
            .padding(20)
            .background(cardBackground)
        }
        .buttonStyle(PlainButtonStyle())
    }

    private var numbersView: some View {
        HStack(spacing: 16) {
            ForEach(record.numbers, id: \.self) { number in
                Text("\(number)")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.primary)
                    .frame(width: 45, height: 45)
                    .background(
                        Circle()
                            .fill(Color(.systemGray6))
                    )
            }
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

