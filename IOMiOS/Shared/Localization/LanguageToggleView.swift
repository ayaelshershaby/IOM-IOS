//
//  LanguageToggleView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import SwiftUI

//struct LanguageToggleView: View {
//
//    @EnvironmentObject var localizationManager: LocalizationManager
//
//    private var isArabic: Bool {
//        localizationManager.language == "ar"
//    }
//
//    var body: some View {
//        ZStack {
//            Capsule()
//                .fill(Color.white.opacity(0.9))
//                .frame(width: 120, height: 44)
//
//            HStack {
//                if isArabic {
//                    Spacer()
//                }
//                HStack(spacing: 6) {
//                    Image(isArabic ? "ar" : "en")
//                        .resizable()
//                        .frame(width: 20, height: 20)
//                        .clipShape(Circle())
//
//                    Text(isArabic ? "AR" : "EN")
//                        .font(.system(size: 14, weight: .bold))
//                        .foregroundColor(.black)
//                }
//                .padding(.horizontal, 14)
//                .padding(.vertical, 8)
//                .background(Color.white)
//                .clipShape(Capsule())
//                .shadow(radius: 2)
//
//                if !isArabic {
//                    Spacer()
//                }
//            }
//            .frame(width: 120, height: 44)
//        }
//        .onTapGesture {
//            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
//                localizationManager.language = isArabic ? "en" : "ar"
//            }
//        }
//    }
//}

struct LanguageToggleView: View {

    @EnvironmentObject var localizationManager: LocalizationManager
    @Namespace private var animation

    private var isArabic: Bool {
        localizationManager.language == "ar"
    }

    var body: some View {
        HStack(spacing: 6) {

            if isArabic {
                langText("AR")
                flagImage("ar")
            } else {
                flagImage("en")
                langText("EN")
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 6)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .shadow(radius: 4)
        .onTapGesture {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                localizationManager.language = isArabic ? "en" : "ar"
            }
        }
    }

    // MARK: - Subviews

    private func flagImage(_ name: String) -> some View {
        Image(name)
            .resizable()
            .frame(width: 22, height: 22)
            .clipShape(Circle())
            .matchedGeometryEffect(id: "flag", in: animation)
    }

    private func langText(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 13, weight: .semibold))
            .foregroundColor(.black)
            .matchedGeometryEffect(id: "text", in: animation)
    }
}



#Preview {
    LanguageToggleView()
        .environmentObject(LocalizationManager())
}
