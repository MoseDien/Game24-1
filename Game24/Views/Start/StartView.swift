import SwiftUI

struct StartView: View {
    let onStart: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            // 顶部：图标和标题
            VStack(spacing: 20) {
                AppIcon()
                appTitle
            }
            .padding(.top, 40)

            // 中间：游戏信息
            ScrollView {
                VStack(spacing: 20) {
                    infoRows
                    HintBox()
                }
                .padding(.horizontal, 30)
            }

            // 底部：开始按钮
            StartButton(action: onStart)
                .padding(.horizontal, 40)
                .padding(.bottom, 40)
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Components
    private var appTitle: some View {
        VStack(spacing: 15) {
            Text(L10n.appTitle)
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.primary)

            Text(L10n.appSubtitle)
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(.secondary)
        }
    }

    private var infoRows: some View {
        VStack(spacing: 20) {
            InfoRow(
                icon: "list.number",
                title: L10n.eightQuestions,
                description: L10n.eightQuestionsDesc
            )

            InfoRow(
                icon: "clock.fill",
                title: L10n.timedChallenge,
                description: L10n.timedChallengeDesc
            )

            InfoRow(
                icon: "trophy.fill",
                title: L10n.performanceRating,
                description: L10n.performanceRatingDesc
            )
        }
        .padding(.vertical, 20)
    }
}


#Preview {
    StartView {
        print("Start tapped")
    }
}
