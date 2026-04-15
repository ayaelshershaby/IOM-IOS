//
//  HomeFlowView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI
struct HomeFlowView: View {

    @EnvironmentObject var router: AppRouter

    var body: some View {
        NavigationStack(path: $router.homePath) {

            HomeView()
                .navigationDestination(for: HomeRoute.self) { route in
                    switch route {
                        
                    case .projects:
                        ProjectsFlowView()

                    case .purchasing:
                        SalesView()

                    case .finance:
                        FinanceView()

                    case .sales:
                        SalesView()

                    case .workflows:
                        SalesView()
                    }
                }
        }
    }
}


//struct HomeFlowViewيي: View {
//    @StateObject private var router = HomeRouter()
//
//    var body: some View {
//        NavigationStack(path: $router.path) {
//            HomeView()
//                .environmentObject(router)
//                .navigationDestination(for: HomeRoute.self) { route in
//                    switch route {
//                    case .projects:
//                        ProjectsView()
//                    case .finance:
//                        FinanceView()
//                    case .sales:
//                        SalesView()
//                    case .workflows:
//                        MyWorkflowsView()
//                    case .purchasing:
//                        MyWorkflowsView()
//                    case .tasks(project: let project, isAllTasks: let isAllTasks, isAssignedToMe: let isAssignedToMe):
//                        TasksView(project: project, isAllTasks: isAllTasks, isAssignedToMe: isAssignedToMe)
//                    case .taskDetails(let taskId):
//                        TaskDetailsView(taskId: taskId)
//                    }
//                }
//        }
//        .environmentObject(router)
//    }
//}

#Preview {
    HomeFlowView()
}
