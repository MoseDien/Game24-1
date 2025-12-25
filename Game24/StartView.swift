import SwiftUI

struct StartView: View {
    let onStart: () -> Void

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            // 标题和图标
            VStack(spacing: 30) {
                // 大图标
                ZStack {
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
                        .frame(width: 150, height: 150)
                        .shadow(color: Color.blue.opacity(0.4), radius: 20, x: 0, y: 10)

                    Text("24")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.white)
                }

                VStack(spacing: 15) {
                    Text("24点挑战")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.primary)

                    Text("脑力训练")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            // 游戏说明
            VStack(spacing: 25) {
                VStack(spacing: 20) {
                    InfoRow(
                        icon: "list.number",
                        title: "8道题目",
                        description: "完成一组8道24点题目"
                    )

                    InfoRow(
                        icon: "clock.fill",
                        title: "计时挑战",
                        description: "记录每道题的用时"
                    )

                    InfoRow(
                        icon: "trophy.fill",
                        title: "成绩评估",
                        description: "完成后显示你的表现"
                    )
                }
                .padding(.vertical, 20)

                // 提示信息
                HStack(spacing: 8) {
                    Image(systemName: "lightbulb.fill")
                        .font(.system(size: 16))
                        .foregroundColor(.yellow)

                    Text("使用加减乘除让4个数字等于24")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.yellow.opacity(0.1))
                )
            }
            .padding(.horizontal, 30)

            Spacer()

            // 开始按钮
            Button(action: onStart) {
                HStack(spacing: 12) {
                    Image(systemName: "play.fill")
                        .font(.system(size: 20, weight: .semibold))

                    Text("开始挑战")
                        .font(.system(size: 22, weight: .bold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.blue,
                                    Color.purple
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .shadow(color: Color.blue.opacity(0.4), radius: 15, x: 0, y: 8)
                )
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 60)
        }
        .background(Color(.systemGroupedBackground))
    }
}

struct InfoRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: 20) {
            // 图标
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.blue.opacity(0.2),
                                Color.purple.opacity(0.2)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 60, height: 60)

                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(.blue)
            }

            // 文本
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.primary)

                Text(description)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding(.horizontal, 25)
    }
}

#Preview {
    StartView {
        print("Start tapped")
    }
}
