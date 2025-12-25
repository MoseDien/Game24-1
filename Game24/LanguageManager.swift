import Foundation
import SwiftUI

// MARK: - Supported Languages
enum AppLanguage: String, CaseIterable {
    case chinese = "zh"
    case english = "en"

    var displayName: String {
        switch self {
        case .chinese: return "简体中文"
        case .english: return "English"
        }
    }
}

// MARK: - Language Manager
class LanguageManager: ObservableObject {
    static let shared = LanguageManager()

    @Published var currentLanguage: AppLanguage {
        didSet {
            UserDefaults.standard.set(currentLanguage.rawValue, forKey: "app_language")
            updateBundle()
        }
    }

    private var bundle: Bundle = Bundle.main

    private init() {
        if let langCode = UserDefaults.standard.string(forKey: "app_language"),
           let lang = AppLanguage(rawValue: langCode) {
            self.currentLanguage = lang
        } else {
            // Check system language
            let systemLang = Locale.current.language.languageCode?.identifier ?? "en"
            self.currentLanguage = systemLang == "zh" ? .chinese : .english
        }
        updateBundle()
    }

    private func updateBundle() {
        guard let path = Bundle.main.path(forResource: currentLanguage.rawValue == "zh" ? "zh-Hans" : "en", ofType: "lproj"),
              let bundle = Bundle(path: path) else {
            self.bundle = Bundle.main
            return
        }
        self.bundle = bundle
    }

    func string(forKey key: String) -> String {
        return bundle.localizedString(forKey: key, value: nil, table: nil)
    }
}

//// MARK: - Localization Extension with LanguageManager
//extension String {
//    var localized: String {
//        return LanguageManager.shared.string(forKey: self)
//    }
//}
