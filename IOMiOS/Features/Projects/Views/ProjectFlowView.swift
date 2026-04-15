//
//  ProjectManagementFlowView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI

struct ProjectsFlowView: View {

    @EnvironmentObject var router: AppRouter
    @State private var path = NavigationPath()
    @StateObject private var projectsViewModel =
           AppContainer.shared.makeProjectsViewModel()
    @StateObject private var tasksViewModel = AppContainer.shared.makeTasksViewModel()

    var body: some View {
        NavigationStack(path: $path) {

            ProjectsView(
                path: $path,
                viewModel: projectsViewModel
            )
                .navigationTitle(L10n.projects)
//                .navigationBarTitleDisplayMode(.inline)
            // 👇 دي أول شاشة فعلية
//                Color.clear
//                   .onAppear {
//                      path.append(ProjectRoute.projectsList)
//                  }
                .navigationDestination(for: ProjectRoute.self) { route in
                    switch route {

                    case .projectsList:
                        ProjectsView(
                            path: $path,
                            viewModel: projectsViewModel
                        )

                    case .tasks(let taskViewType, let projects):
                        TasksView(
                            viewType : taskViewType,
                            projects: projects,
                            viewModel: tasksViewModel
                        )

                    case .taskDetails(let taskItem):
                        TaskDetailsView(
                            taskItem: taskItem,
                            viewModel: tasksViewModel)

                    case .addTask(let projectId):
                        AddTaskView(projectId: projectId)
                    }
                }
        }
    }
}

//
//struct ProjectFlowView: View {
//    @StateObject private var router = ProjectRouter()
//
//    var body: some View {
//        NavigationStack(path: $router.path) {
//            ProjectsView()
//                .environmentObject(router)
//                .navigationDestination(for: ProjectRoute.self) { route in
//                    switch route {
//
//                    case .projectsList:
//                        ProjectsView()
//
//                    case let .tasks(project, isAllTasks, isAssignedToMe):
//                        TasksView(
//                            project: project,
//                            isAllTasks: isAllTasks,
//                            isAssignedToMe: isAssignedToMe
//                        )
//
//                    case let .taskDetails(taskId):
//                        TaskDetailsView(taskId: taskId)
//
//                    case let .addTask(projectId):
//                        AddTaskView(projectId: projectId)
//                    }
//                }
//        }
//    }
//}




