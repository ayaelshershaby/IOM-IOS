//
//  TaskStatusEnum.swift
//  IOMiOS
//
//  Created by tmkn macpro on 08/02/2026.
//

import SwiftUI


// MARK: - 🔹  Task Status Enum
//enum TaskStatus: String, Decodable, CaseIterable {
//    case completed = "Completed"
//    case open = "Open"
//    case underReview = "Under Review"
//}


enum TaskStatus: String, Decodable, CaseIterable{
    case inReview = "InReview"
    case created = "Created"
    case completed = "Completed"
    case unknown
}


extension TaskStatus {
    var title: String {
        rawValue
    }

    var color: Color {
        switch self {
        case .completed: return .green
        case .created: return .blue
        case .inReview: return .orange
        case .unknown: return .gray
        }
    }
    
    var icon: String {
        switch self {
        case .completed: return "checkmark.circle.fill"
        case .created: return "circle"
        case .inReview: return "clock.fill"
        case .unknown: return "clock.fill"
        }
        
    }
    
}

