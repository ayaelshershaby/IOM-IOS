//
//  HomeRouter.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import Foundation
import Combine
import SwiftUI


final class HomeRouter: ObservableObject {
    @Published var path = NavigationPath()

    func push(_ route: HomeRoute) {
        path.append(route)
    }

    func pop() {
        path.removeLast()
    }

    func popToRoot() {
        path.removeLast(path.count)
    }
}
