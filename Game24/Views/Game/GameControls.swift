import SwiftUI

struct GameControls: View {
    let onDone: () -> Void
    let onNext: () -> Void

    var body: some View {
        HStack(spacing: 30) {
            doneButton
            nextButton
        }
        .padding(.bottom, 60)
    }

    private var doneButton: some View {
        Button(action: onDone) {
            Text(L10n.done)
                .font(.headline)
                .foregroundColor(.white)
                .frame(width: 140, height: 50)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.green)
                )
        }
    }

    private var nextButton: some View {
        Button(action: onNext) {
            Text(L10n.next)
                .font(.headline)
                .foregroundColor(.white)
                .frame(width: 140, height: 50)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.gray)
                )
        }
    }
}
