//
//  GlobalFeedbackOverlay.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

import SwiftUI

import SwiftUI

struct GlobalFeedbackOverlay: View {

    @EnvironmentObject var uiState: UIStateManager

    var body: some View {

        ZStack {

            // 🔵 Loading → Full Screen
            if case .loading(let msg) = uiState.state {
                LoadingOverlay(message: msg)
                    .transition(.opacity)
            }

            // 🟢 Success Toast
            if case .success(let msg) = uiState.state {
                toastView(message: msg ?? "" , icon: "checkmark.circle.fill")
            }

            // 🔴 Error Toast
            if case .error(let msg) = uiState.state {
                toastView(message: msg, icon: "xmark.circle.fill")
            }
        }
        .animation(.easeInOut(duration: 0.25), value: uiState.state)
    }
}


private extension GlobalFeedbackOverlay {

    func toastView(message: String, icon: String) -> some View {

        VStack {
            Spacer()

            HStack(spacing: 12) {

                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.black)

                Text(message)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(.black)

                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 50)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.white.opacity(0.1))
            )
            .shadow(radius: 10)
            .padding(.horizontal, 16)
            .padding(.bottom, 45)
            .transition(
                .move(edge: .bottom)
                .combined(with: .opacity)
            )
            .onAppear {
                autoDismiss()
            }
        }
        .ignoresSafeArea(.keyboard)
    }

    func autoDismiss() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            withAnimation {
                uiState.state = .idle
            }
        }
    }
}







struct SuccessOverlay: View {

    let message: String?

    var body: some View {
        ZStack {

            Color.black.opacity(0.15)
                .ignoresSafeArea()

            VStack(spacing: 16) {

                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 50))
                    .foregroundStyle(.green)

                if let message {
                    Text(message)
                        .font(.headline)
                }
            }
            .padding(24)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .transition(.opacity)
    }
}


struct ErrorOverlay: View {

    let message: String

    var body: some View {
        ZStack {

            Color.black.opacity(0.15)
                .ignoresSafeArea()

            VStack(spacing: 16) {

                Image(systemName: "xmark.octagon.fill")
                    .font(.system(size: 50))
                    .foregroundStyle(.red)

                Text(message)
                    .font(.headline)
                    .multilineTextAlignment(.center)
            }
            .padding(24)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .transition(.opacity)
    }
}
