//
//  ConfigLoader.swift
//  IOMiOS
//
//  Created by tmkn macpro on 31/01/2026.
//

import Foundation

final class ConfigLoader {

    func load(from data: Data) throws -> AppConfig {
        let decoder = JSONDecoder()
        return try decoder.decode(AppConfig.self, from: data)
    }
}
