//
//  LoginView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import SwiftUI
import AlertToast
import Combine

struct LoginView: View {

    @State private var userId: String = ""
    @State private var password: String = ""
    
    @StateObject private var viewModel: LoginViewModel
    @State private var showDocumentPicker = false
    @EnvironmentObject var router: AppRouter
    @EnvironmentObject var sessionManager : SessionManager
   
    
    // ✅ Custom init
    init(viewModel: LoginViewModel) {
           _viewModel = StateObject(wrappedValue: viewModel)
    }
    var body: some View {
        ZStack {

            // MARK: - 🔹Background Image
            Image("IOMBg")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            // 🔹Dark overlay for better contrast
            Color.black.opacity(0.15)
                            .ignoresSafeArea()
            // MARK: - 🔹Language Toggle (Top Right)
                VStack {
                    HStack {
                        Spacer()
                        LanguageToggleView()
                    }
                    .padding(.trailing, 20)
                    .padding(.top, 35)
                    Spacer()
                }
            
            // MARK: - 🔹Glass Card
            VStack(spacing: 22) {
              
                // MARK: - 🔹App Title
            VStack(spacing: 6) {
                Text("IOM")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Intelligent Operation Management")
                    .font(.footnote)
                    .foregroundColor(.white.opacity(0.85))
 
            }
             //MARK: - 🔹Upload Config
//                Button {
//                    showDocumentPicker = true
//                } label: {
//                    Label(
//                    LocalizedStringKey(L10n.uploadConfigFile),
//                    systemImage: "doc.badge.plus")
//                    .font(.footnote)
//                    .foregroundColor(.white)
//                }
                // MARK: - 🔹Legal Entity
                Menu {
                    ForEach(viewModel.legalEntities) { entity in
                        Button(entity.name) {
                            viewModel.selectedLegalEntity = entity
                                viewModel.saveSelectedLegalEntity(entity)
                        }
                    }
                } label: {
                    HStack {
                        Image(systemName: "building.2.fill")
                            .foregroundColor(.white.opacity(0.8))

                        Text(LocalizedStringKey(viewModel.selectedLegalEntity?.name ?? L10n.selectLegalEntity))
                        .foregroundColor(
                            viewModel.selectedLegalEntity == nil ? .white.opacity(0.6) : .white
                        )

                        Spacer()
                        Image(systemName: "chevron.down")
                            .foregroundColor(.white.opacity(0.6))
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.ultraThinMaterial)
                    )
                }
                .disabled(!viewModel.isConfigUploaded)
                .opacity(viewModel.isConfigUploaded ? 1 : 0.5)

                
                
                // MARK: - 🔹User ID
                GlassTextField2(
                    placeholder: L10n.userId,
                    systemImage: "person.fill",
                    isSecure: false,
                    text: $userId
                )
                .disabled( viewModel.selectedLegalEntity == nil)
                .opacity( viewModel.selectedLegalEntity == nil ? 0.5 : 1)

                // MARK: - 🔹Password
                GlassTextField2(
                    placeholder: L10n.password,
                    systemImage: "lock.fill",
                    isSecure: true,
                    text: $password
                )
                .disabled( viewModel.selectedLegalEntity == nil)
                .opacity( viewModel.selectedLegalEntity == nil ? 0.5 : 1)

                
                // MARK: - 🔹Login Button
                Button {
                    viewModel.login(
                        userId: userId,
                        password:password,
                        sessionManager: sessionManager,
                        onSuccess: {
                        router.flow = .main
                      }
                    )
                } label: {
                    Text(LocalizedStringKey(L10n.login))
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.teal)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding(.top, 8)
                .disabled(
                    !viewModel.isConfigUploaded ||
                    viewModel.selectedLegalEntity == nil ||
                    userId.isEmpty ||
                    password.isEmpty
                )
                .opacity(
                    (!viewModel.isConfigUploaded ||
                     viewModel.selectedLegalEntity == nil) ? 0.6 : 1
                )
                
                // MARK: - 🔹Version
                Text("v1.0.0")
                    .font(.caption2)
                    .foregroundColor(.white.opacity(0.7))
            }
            .padding(26)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 30))
            .shadow(color: .black.opacity(0.25), radius: 25)
            .padding(.horizontal, 24)
        }
        .sheet(isPresented: $showDocumentPicker) {
            UploadConfigDocumentPicker { data in
                viewModel.uploadConfig(data: data)
                
            }
        }
        .task {
            viewModel.loadInitailState()
        }

        

    }
}








struct RTLTextField: UIViewRepresentable {

    @Binding var text: String
    let placeholder: String
    let isSecure: Bool

    @Environment(\.layoutDirection) var direction

    func makeUIView(context: Context) -> UITextField {
        let textField = UITextField()

        textField.borderStyle = .none
        textField.backgroundColor = .clear
        textField.autocorrectionType = .no
        textField.autocapitalizationType = .none
        textField.font = UIFont.systemFont(ofSize: 16)

        textField.delegate = context.coordinator

        return textField
    }

    func updateUIView(_ uiView: UITextField, context: Context) {

        uiView.text = text
        uiView.placeholder = NSLocalizedString(placeholder, comment: "")
        uiView.isSecureTextEntry = isSecure

        if direction == .rightToLeft {
            uiView.textAlignment = .right
            uiView.semanticContentAttribute = .forceRightToLeft
        } else {
            uiView.textAlignment = .left
            uiView.semanticContentAttribute = .forceLeftToRight
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, UITextFieldDelegate {
        let parent: RTLTextField

        init(_ parent: RTLTextField) {
            self.parent = parent
        }

        func textFieldDidChangeSelection(_ textField: UITextField) {
            parent.text = textField.text ?? ""
        }
    }
}




struct GlassTextField2: View {

    let placeholder: String
    let systemImage: String
    let isSecure: Bool
    @Binding var text: String

    @Environment(\.layoutDirection) var direction

    var body: some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundColor(.white.opacity(0.8))
            
            RTLTextField(
              text: $text,
              placeholder:placeholder,
              isSecure: isSecure
            )
            .frame(height: 44)

        }
        .padding(.horizontal)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
        )
    }

    private var icon: some View {
        Image(systemName: systemImage)
            .foregroundColor(.white.opacity(0.8))
    }
}
