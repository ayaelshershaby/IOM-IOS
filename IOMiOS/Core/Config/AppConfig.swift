//
//  AppConfig.swift
//  IOMiOS
//
//  Created by tmkn macpro on 31/01/2026.
//

import Foundation

struct AppConfig: Codable {
    let baseUrl: String
    let clientId: String
    let clientSecret: String
    let tenantId: String
}
