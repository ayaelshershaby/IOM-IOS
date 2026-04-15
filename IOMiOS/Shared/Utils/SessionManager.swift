//
//  SessionManager.swift
//  IOMiOS
//
//  Created by tmkn macpro on 07/02/2026.
//

import Foundation
import Combine


final class SessionManager: ObservableObject {

    @Published private(set) var user: UserSession?
    

    init() {
        self.user = UserSessionStorage.current
    }

    var isLoggedIn: Bool {
        user != nil
    }

    func login(with session: UserSession) {
        UserSessionStorage.current = session
        user = session
    }

    func logout() {
        UserSessionStorage.clear()
        user = nil
    }
}




