//
//  ProfileFlowView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 07/02/2026.
//


import SwiftUI
struct ProfileFlowView: View {

    @EnvironmentObject var router: AppRouter

    var body: some View {
        NavigationStack(path: $router.profilePath) {

            ProfileView()
                .navigationDestination(for: ProfileRoute.self) { route in
                    switch route {
                   

                    case .profile:
                        ProfileView()

                    }
                }
        }
    }
}

#Preview {
    ProfileFlowView()
}
