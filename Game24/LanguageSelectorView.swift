import SwiftUI

struct LanguageSelectorView: View {
    @EnvironmentObject private var languageManager: LanguageManager

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Language / 语言")
                .font(.headline)
                .foregroundColor(.primary)

            ForEach(AppLanguage.allCases, id: \.self) { language in
                Button(action: {
                    withAnimation {
                        languageManager.currentLanguage = language
                    }
                }) {
                    HStack {
                        Text(language.displayName)
                            .font(.body)
                            .foregroundColor(.primary)

                        Spacer()

                        if languageManager.currentLanguage == language {
                            Image(systemName: "checkmark")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(.vertical, 12)
                    .padding(.horizontal, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(languageManager.currentLanguage == language ?
                                Color.blue.opacity(0.1) : Color.clear)
                    )
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
    }
}

#Preview {
    LanguageSelectorView()
        .environmentObject(LanguageManager.shared)
}
