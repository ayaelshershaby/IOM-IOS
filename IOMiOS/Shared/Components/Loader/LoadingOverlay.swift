//
//  LoadingOverlay.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

import SwiftUI

struct LoadingOverlay: View {

    let message: String?

    var body: some View {
        ZStack {

            Color.black.opacity(0.15)
                .ignoresSafeArea()

            VStack(spacing: 16) {

                ProgressView()
                    .scaleEffect(1.4)
                    .tint(.primary)

                if let message {
                    Text(message)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .padding(24)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .transition(.opacity)
    }
}
