//
//  LoadingModifier.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

import SwiftUI

struct LoadingModifier: ViewModifier {

    @EnvironmentObject var loader: AppLoader

    func body(content: Content) -> some View {
        ZStack {
            content

            if loader.isLoading {
                LoadingOverlay(message: loader.message)
            }
        }
    }
}


extension View {
    func withGlobalLoader() -> some View {
        self.modifier(LoadingModifier())
    }
}
