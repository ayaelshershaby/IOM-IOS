//
//  UIStateManager.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

import SwiftUI
import Combine

final class UIStateManager: ObservableObject {

    @Published var state: ViewState = .idle

    func startLoading(_ message: String? = nil) {
        withAnimation {
            state = .loading(message)
        }
    }

    func showSuccess(_ message: String? = nil) {
        withAnimation {
            state = .success(message)

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                self.state = .idle
            }
        }
    }

   
    func showError(_ message: String) {
        withAnimation {
            state = .error(message)

            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                self.state = .idle
            }
        }
    }


    func reset() {
        state = .idle
    }
}




enum ViewState : Equatable{
    case idle
    case loading(String?)
    case success(String?)
    case error(String)
}
