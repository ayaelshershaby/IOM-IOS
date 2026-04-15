//
//  AppRoute.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//




enum AppRoute: Hashable {
    case auth
    case main
    case projectManagement
    case finance
    case sales
    case purchasing
}




enum HomeRoute: Hashable {
    case projects
    case purchasing
    case finance
    case sales
    case workflows
}



enum ProjectRoute: Hashable , Equatable {
    case projectsList
    case tasks(viewType: TaskViewType, projects: [Project]?)
    case taskDetails(taskItem: TaskItem)
    case addTask(projectId: String)
}


enum ProfileRoute: Hashable {
    case profile
}

