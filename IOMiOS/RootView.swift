//
//  RootView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import SwiftUI
struct RootView: View {

    @EnvironmentObject var router: AppRouter
    @EnvironmentObject var localizationManager: LocalizationManager
//    @StateObject private var snackbar = SnackbarManager.shared
    let container = AppContainer.shared
    

    var body: some View {
       
            Group {
                switch router.flow {
                case .auth:
                    LoginView(viewModel: container.makeLoginViewModel())
                case .main:
                    MainTabView()
                case .projectManagement:
                    ProjectsFlowView()
                    
                case .finance:
                    FinanceFlowView()
                    
                case .sales:
                    SalesFlowView()
                    
                case .purchasing:
                    SalesFlowView()
                }
            }
           
        
        .id(localizationManager.language)
        .snackbar(.shared)
        .environment(\.locale, Locale(identifier: localizationManager.language))
        .environment(\.layoutDirection,
                      localizationManager.language == "ar" ? .rightToLeft : .leftToRight)
        
    
    }
}
