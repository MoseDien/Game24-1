import SwiftUI

struct StartView: View {
    let onStart: () -> Void
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    var body: some View {
        if horizontalSizeClass == .regular {
            horizontalLayout
        } else {
            verticalLayout
        }
    }

    // MARK: - Vertical Layout (Portrait)
    private var verticalLayout: some View {
        ScrollView {
            VStack(spacing: 30) {
                VStack(spacing: 30) {
                    AppIcon()
                    appTitle
                }
                .padding(.top, 60)

                VStack(spacing: 25) {
                    infoRows
                    HintBox()
                }
                .padding(.horizontal, 30)

                StartButton(action: onStart)
                    .padding(.bottom, 60)
            }
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Horizontal Layout (Landscape)
    private var horizontalLayout: some View {
        GeometryReader { geometry in
            HStack(spacing: 30) {
                // 左边：主要内容
                VStack(spacing: 20) {
                    VStack(spacing: 20) {
                        AppIcon()
                            .scaleEffect(0.8)
                        appTitle
                    }

                    VStack(spacing: 15) {
                        infoRows
                        HintBox()
                    }
                    .padding(.horizontal, 20)
                }
                .frame(maxWidth: .infinity)

                // 右边：开始按钮
                VStack {
                    StartButton(action: onStart)
                }
                .frame(width: geometry.size.width * 0.4)
                .frame(maxHeight: .infinity)
            }
            .padding(.horizontal, 40)
            .padding(.vertical, 20)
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
