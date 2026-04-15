//
//  SnackbarManager.swift
//  IOMiOS
//
//  Created by tmkn macpro on 01/02/2026.
//

import SwiftUI
import Combine

@MainActor
final class SnackbarManager: ObservableObject {

    static let shared = SnackbarManager()

    @Published var message: String? = nil

    func show(_ message: String, duration: Double = 2.5) {
        self.message = message

        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
            withAnimation {
                self.message = nil
            }
        }
    }
}


struct SnackbarModifier: ViewModifier {

    @ObservedObject var manager: SnackbarManager

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .bottom) {
                SnackbarContainer(message: manager.message)
            }
    }
}
struct SnackbarContainer: View {

    let message: String?

    var body: some View {
        Group {
            if let message {
                SnackbarView(message: message)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(
            .spring(response: 0.35, dampingFraction: 0.9),
            value: message
        )
        .padding(.bottom, 24)
    }
}


extension View {
    func snackbar(_ manager: SnackbarManager) -> some View {
        self.modifier(SnackbarModifier(manager: manager))
    }
}
