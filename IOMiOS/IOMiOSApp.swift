//
//  IOMiOSApp.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//


import SwiftUI

@main
struct IOMiOSApp: App {

    @StateObject private var router = AppRouter()
    @StateObject private var localizationManager = LocalizationManager()
    @StateObject private var sessionManager = AppContainer.shared.sessionManager
    @StateObject private var uiState = AppContainer.shared.uiState

    var body: some Scene {
        WindowGroup {
            ZStack {
                RootView()
                GlobalFeedbackOverlay()
            }
            .environmentObject(uiState)
            .environmentObject(router)
            .environmentObject(localizationManager)
            .environmentObject(sessionManager)
        }
    }
}





