//
//  UserInfo.swift
//  IOMiOS
//
//  Created by tmkn macpro on 07/02/2026.
//

struct UserSession: Codable {
    let userId: String
    let userName: String
    let workerName: String
    let personnelNumber: String
    let userType: UserType
}

enum UserType: String, Codable {
    case admin = "Admin"
    case user = "User"
    case technicalManager = "TechnicalManager"
    case projectManager = "ProjectManager"
    
    case unknown
}
