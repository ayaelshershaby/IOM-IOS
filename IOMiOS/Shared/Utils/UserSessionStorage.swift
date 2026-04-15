//
//  UserSessionStorage.swift
//  IOMiOS
//
//  Created by tmkn macpro on 07/02/2026.
//
import Foundation

enum UserDefaultsKeys {
    static let userSession = "user_session"
}

final class UserSessionStorage {

    static var current: UserSession? {
        get {
            guard let data = UserDefaults.standard.data(
                forKey: UserDefaultsKeys.userSession
            ) else { return nil }

            return try? JSONDecoder().decode(UserSession.self, from: data)
        }
        set {
            guard let newValue else {
                UserDefaults.standard.removeObject(
                    forKey: UserDefaultsKeys.userSession
                )
                return
            }

            if let data = try? JSONEncoder().encode(newValue) {
                UserDefaults.standard.set(data, forKey: UserDefaultsKeys.userSession)
            }
        }
    }

    static func clear() {
        UserDefaults.standard.removeObject(
            forKey: UserDefaultsKeys.userSession
        )
    }
}
