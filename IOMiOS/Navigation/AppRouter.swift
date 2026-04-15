//
//  NavigationRouter.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import Combine
import SwiftUI


//enum AppFlow {
//    case auth
//    case mainTabs
//
//}

final class AppRouter: ObservableObject {

    // Root Flow
    @Published var flow: AppRoute = .auth

    // Home navigation
    @Published var homePath: [HomeRoute] = []
    
    // Projects navigation
    @Published var projectPath: [ProjectRoute] = []
    

    // Profile navigation
    @Published var profilePath: [ProfileRoute] = []
    
    // MARK: - Root actions
       func logout() {
           // reset all stacks
           homePath.removeAll()
           projectPath.removeAll()
           profilePath.removeAll()

           withAnimation(.easeInOut) {
               flow = .auth
           }
       }
}

