//
//  TaskViewType.swift
//  IOMiOS
//
//  Created by tmkn macpro on 12/02/2026.
//

enum TaskViewType: Hashable {
    case assignedToMe
    case allTasks
    case projectTasks(project: Project)
}

extension TaskViewType {
    var contextKey: String {
        switch self {
        case .allTasks:
            return "all"
        case .assignedToMe:
            return "assigned"
        case .projectTasks(let project):
            return "project_\(project.id)"
        }
    }
}
