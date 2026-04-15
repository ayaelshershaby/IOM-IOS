//
//  TokenStorage.swift
//  IOMiOS
//
//  Created by tmkn macpro on 31/01/2026.
//

import Foundation


final class TokenStorage {

    private let tokenKey = "auth_token"
    private let configKey = "app_config"

    private let defaults = UserDefaults.standard

    // MARK: - 🔹 Token

    func saveToken(_ token: String) {
        defaults.set(token, forKey: tokenKey)
    }

    func loadToken() -> String? {
        defaults.string(forKey: tokenKey)
    }

    func clearToken() {
        defaults.removeObject(forKey: tokenKey)
    }

    // MARK: - 🔹 App Config
    func saveConfig(_ config: AppConfig) {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(config) {
            defaults.set(data, forKey: configKey)
        }
    }

    func loadConfig() -> AppConfig? {
        guard let data = defaults.data(forKey: configKey) else { return nil }

        let decoder = JSONDecoder()
        return try? decoder.decode(AppConfig.self, from: data)
    }

    
    
   

    func clearConfig() {
        defaults.removeObject(forKey: configKey)
    }
}








