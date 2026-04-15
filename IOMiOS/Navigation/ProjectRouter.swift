//
//  ProjectRouter.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import Foundation
import Combine
import SwiftUI



final class ProjectRouter: ObservableObject {
    @Published var path = NavigationPath()

    func push(_ route: ProjectRoute) {
        path.append(route)
    }

    func pop() {
        path.removeLast()
    }
}
