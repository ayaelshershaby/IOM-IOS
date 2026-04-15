//
//  ToastView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

import SwiftUI

struct SnackToastView: View {

    let message: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 12) {

            Image(systemName: systemImage)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white.opacity(0.9))

            Text(message)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.white)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial)
        .background(Color.black.opacity(0.35))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(color: .black.opacity(0.25), radius: 10, y: 6)
        .padding(.horizontal, 16)
    }
}
