//
//  SnackbarView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 01/02/2026.
//

import SwiftUI

//struct SnackbarView: View {
//
//    @ObservedObject var manager = SnackbarManager.shared
//
//    var body: some View {
//        VStack {
//            Spacer()
//
//            if let message = manager.message {
//                Text(message)
//                    .foregroundColor(.white)
//                    .padding(.vertical, 12)
//                    .padding(.horizontal, 16)
//                    .background(
//                        Capsule()
//                            .fill(Color.black.opacity(0.85))
//                    )
//                    .padding(.bottom, 24)
//                    .transition(.move(edge: .bottom).combined(with: .opacity))
//            }
//        }
//        .animation(.easeInOut, value: manager.message)
//        .ignoresSafeArea()
//    }
//}


struct SnackbarView: View {

    let message: String

    var body: some View {
        Text(message)
            .font(.footnote)
            .foregroundColor(.white)
            .padding(.vertical, 12)
            .padding(.horizontal, 18)
            .background(
                Capsule()
                    .fill(Color.black.opacity(0.85))
            )
            .shadow(radius: 8)
    }
}
