//
//  AppLoader.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

import SwiftUI
import Combine 

final class AppLoader: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var message: String? = nil

    func show(_ message: String? = nil) {
        withAnimation(.easeInOut) {
            self.message = message
            self.isLoading = true
        }
    }

    func hide() {
        withAnimation(.easeInOut) {
            self.isLoading = false
            self.message = nil
        }
    }
}
