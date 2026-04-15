//
//  Task.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI

// MARK: - 🔹  TaskItem Model
struct TaskItem: Identifiable, Hashable ,Decodable{
    let id: Int
    let title: String
    let projectId: String
    let projectName: String
    let status: TaskStatus
    let dueDate: Date
//    let dueDate: String
    let technicalManager: String
    let projectManager: String
    let taskType: String
}

//struct TaskItem: Identifiable, Hashable , Decodable {
//    let id: String
//    let title: String
//    let assignedToMe: Bool
//    let projectId: String
//    let projectName: String?
//    let status: TaskStatus
//    let dueDate: Date
//    let technicalManager: String
//    let projectManager: String
//    let taskType: String
//}

extension TaskItem {
    var isOverdue: Bool {
        dueDate < Date() && status != .completed
    }
}
