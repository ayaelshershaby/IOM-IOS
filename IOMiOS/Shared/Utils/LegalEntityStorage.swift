//
//  DefaultsKeys.swift
//  IOMiOS
//
//  Created by tmkn macpro on 04/02/2026.
//

import Foundation


enum LegalEntityDefaultsKeys {
    static let selectedLegalEntity = "selected_legal_entity"
}

final class LegalEntityStorage {
    static var selectedLegalEntity: LegalEntity? {
        get {
            guard let data = UserDefaults.standard.data(
                forKey: LegalEntityDefaultsKeys.selectedLegalEntity
            ) else { return nil }

            return try? JSONDecoder().decode(LegalEntity.self, from: data)
        }
        set {
            if let newValue,
               let data = try? JSONEncoder().encode(newValue) {
                UserDefaults.standard.set(data, forKey: LegalEntityDefaultsKeys.selectedLegalEntity)
            } else {
                UserDefaults.standard.removeObject(
                    forKey: LegalEntityDefaultsKeys.selectedLegalEntity
                )
            }
        }
    }
}




