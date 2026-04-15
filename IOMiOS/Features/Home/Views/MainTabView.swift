//
//  HomeTabView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import SwiftUI

struct MainTabView: View {

    var body: some View {
        TabView (){
            HomeFlowView()
                .tabItem {
                    Label(LocalizedStringKey(L10n.home), systemImage: "house")
                }

            
//            ProfileView()
            ProfileFlowView()
                .tabItem {
                    Label(LocalizedStringKey(L10n.profile), systemImage: "person")
                }

        }
        .tint(.IOMPrimary)
    }
}


                
    
#Preview {
    MainTabView()
}

