//
//  LocalizationManager.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import Combine
import Foundation

final class LocalizationManager: ObservableObject {

    @Published var language: String {
           didSet {
               UserDefaults.standard.set(language, forKey: "app_language")
               Bundle.setLanguage(language)
           }
       }
    
    init() {
           // 1️⃣  if there is a prefered language selected before
           if let savedLanguage = UserDefaults.standard.string(forKey: "app_language") {
               self.language = savedLanguage
           } else {
               // 2️⃣ choose the iPhone language
               self.language = Locale.current.language.languageCode?.identifier ?? "en"
           }

           Bundle.setLanguage(language)
       }
}



