//
//  ProfileView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import SwiftUI


struct ProfileView: View {

    @EnvironmentObject var sessionManager: SessionManager
    @State private var appear = false
    @Environment(\.scenePhase) private var scenePhase
    @EnvironmentObject var router: AppRouter

    var body: some View {
        VStack {
            ScrollView{
                if let user = sessionManager.user {
                    content(user: user)
                }
            }
            .navigationTitle(LocalizedStringKey(L10n.profile))
        }
        .onAppear {
            triggerAnimation()

        }
    }
    private func triggerAnimation() {
        appear = false
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
            withAnimation(.easeOut(duration: 0.6)) {
                appear = true
            }
        }
    }

}



// MARK: - 🔹 Content
private extension ProfileView {

    func content(user: UserSession) -> some View {
        ScrollView {
            VStack(spacing: 24) {
      infoCard {
       VStack{
                HStack(spacing: 14) {
                    // 👤 System Image Avatar
                    ProfileAvatar()
                    VStack(alignment: .leading, spacing: 4) {
                        Text(user.userName)
                         .font(.system(size: 16, weight: .semibold))
                                
                        Text(user.userId)
                            .font(.system(size: 13))
                            .foregroundStyle(.secondary)
                        }
                        Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.secondary)
                    }
           Divider()
               .opacity(0.15)
           ProfileInfoRow(title: "Worker ID", value: user.personnelNumber ?? "-")
           ProfileInfoRow(title: "Worker Name", value: user.workerName ?? "-")
            ProfileInfoRow(title: "User Type", value: user.userType.rawValue.capitalized)
            }
        }
        logoutButton
                  
            }
            .padding()
            .opacity(appear ? 1 : 0)
            .offset(y: appear ? 0 : 30)
        }
    }
}


// MARK: - 🔹 Info Card
private extension ProfileView {

    func infoCard(@ViewBuilder content: () -> some View) -> some View {
        VStack(spacing: 16) {
            content()
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 20))

        .offset(y: appear ? 0 : 16)
        .opacity(appear ? 1 : 0)
        .animation(.easeOut(duration: 0.35), value: appear)
        
        

    }
}

// MARK: - 🔹 Logout Button
private extension ProfileView {

    var logoutButton: some View {
        Button(role: .destructive) {
            withAnimation {
                sessionManager.logout()
                router.logout()
            }
        } label: {
            Text("Log Out")
                .frame(maxWidth: .infinity)
                .padding()
                .background(.ultraThinMaterial)
                .foregroundStyle(.red)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .padding(.top, 12)
        .opacity(appear ? 1 : 0)
        .animation(.easeOut.delay(0.1), value: appear)
        
    }
}





#Preview {
    ProfileView()
}


// MARK: - 🔹 Profile Info Row
struct ProfileInfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.callout)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .font(.callout.weight(.semibold))
        }
        .frame(height: 22)
    }
}


// MARK: - 🔹 Profile Avatar
struct ProfileAvatar: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color(.systemGray6))
                .overlay(
                    Circle()
                        .stroke(Color.primary.opacity(0.08))
                )
                .frame(width: 44, height: 44)

            Image(systemName: "person.fill")
                .font(.system(size: 20))
                .foregroundStyle(Color.IOMPrimary)
        }
    }
}


