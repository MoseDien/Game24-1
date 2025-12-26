import SwiftUI

struct TimerDisplay: View {
    let formattedTime: String

    var body: some View {
        VStack(spacing: 10) {
            Text(L10n.time)
                .font(.headline)
                .foregroundColor(.secondary)

            Text(formattedTime)
                .font(.system(size: 48, weight: .bold, design: .monospaced))
                .foregroundColor(.primary)
        }
    }
}
