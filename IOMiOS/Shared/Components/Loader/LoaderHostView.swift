//
//  LoaderHostView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

import SwiftUI

struct LoaderHostView<Content: View>: View {

    @EnvironmentObject var loader: AppLoader
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            content

            if loader.isLoading {
                LoadingOverlay(message: loader.message)
            }
        }
        .animation(.easeInOut, value: loader.isLoading)
    }
}
