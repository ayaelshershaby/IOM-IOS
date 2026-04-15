//
//  AuthViewModel.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import Foundation
import Combine


@MainActor
final class LoginViewModel: ObservableObject {

//    @Published var isLoading = false
//    @Published var errorMessage: String?
//    @Published var successMessage: String?
    private let uiState: UIStateManager
    
    
    
    @Published var legalEntities: [LegalEntity] = []
    @Published var selectedLegalEntity: LegalEntity?
    @Published var isConfigUploaded: Bool = false
    private let tokenStorage = TokenStorage()


    private let configLoader = ConfigLoader()
//    @EnvironmentObject var router: NavigationRouter
//    private let router: NavigationRouter
//
//    init(router: NavigationRouter) {
//        self.router = router
//    }
    
    private let authService: AuthService
    
    init(authService: AuthService,
         uiState: UIStateManager) {
        self.authService = authService
        self.uiState = uiState
    }

    // MARK: - 🔹Upload Config
    func uploadConfig(data: Data) {

        uiState.startLoading("Loading ...")
        Task {
            do {
                // 1️⃣ Decode JSON using ConfigLoader
                let config = try configLoader.load(from: data)
                // 2️⃣ Get token
                try await authService.getToken(from: config)
                // 3️⃣ Update state
                isConfigUploaded = true
                uiState.showSuccess("Configuration uploaded successfully 🎉")
                await fetchLegalEntities()
                
            } catch {
                uiState.showError("Invalid config or token failed")
            }
        }

    }
    
    // MARK: - Load Initial State
    func loadInitailState() {
        // =============================
        // TODO: Remove the following 2  lines if we activate the Upload Config file
        let config = AppConfig(
            baseUrl: "https://tamkeen-devf711f8fd6334a3bfdevaos.axcloud.dynamics.com",
            clientId: "c954a4f0-0a6b-45a0-b2c4-e6b174b6fcf8",
            clientSecret:"YOUR_SECRET_HERE",
            tenantId: "419f1ff6-714b-4517-8ac2-f662f79e661c"
        )
        tokenStorage.saveConfig(config)
        //================================
        // 1️⃣
        guard let savedConfig = tokenStorage.loadConfig() else {
            isConfigUploaded = false
            return
        }

        uiState.startLoading("Loading ...")
        Task {
            do {
                isConfigUploaded = true
                // 2️⃣ Fetch legal entities
               try await fetchLegalEntities()
             // 3️⃣ Restore selected entity
                loadSavedLegalEntityIfExists()
                uiState.showSuccess("Legal Entities are Available 🎉")
            } catch {
                uiState.showError("Failed to initialize app")
            }
        }
    }

    
    // MARK: - 🔹Fetch Legal Entities
    func fetchLegalEntities() async {
        do {
            
            let entities = try await authService.getLegalEntities()
            legalEntities = entities
        } catch {
            uiState.showError( "Failed to load legal entities")
        }
    }
    // MARK: - 🔹Save selected Legal Entity
    func saveSelectedLegalEntity(_ entity: LegalEntity) {
        if let data = try? JSONEncoder().encode(entity) {
            UserDefaults.standard.set(data, forKey: LegalEntityDefaultsKeys.selectedLegalEntity)
        }
    }
    // MARK: - 🔹Load saved Legal Entity
    func loadSavedLegalEntityIfExists() {
        guard
            let data = UserDefaults.standard.data(
                forKey: LegalEntityDefaultsKeys.selectedLegalEntity
            ),
            let savedEntity = try? JSONDecoder().decode(
                LegalEntity.self,
                from: data
            )
        else { return }

        if let match = legalEntities.first(where: { $0.id == savedEntity.id }) {
            selectedLegalEntity = match
        }
    }


    
    
//    DefaultsStorage.selectedLegalEntity = entity   // save
//    let entity = DefaultsStorage.selectedLegalEntity // load
    
    // MARK: - 🔹 Validate credentials & create session
    func login(
        userId: String,
        password: String,
        sessionManager: SessionManager,
        onSuccess: @escaping () -> Void
    ) {
        guard let entityId = selectedLegalEntity?.id else {
            uiState.showSuccess("Please select a legal entity")
            return
        }

        guard !userId.isEmpty, !password.isEmpty else {
            uiState.showError("Please enter user ID and password")
            return
        }

        uiState.startLoading("Loading ...")

        Task {
            do {
                // 1️⃣ Validate credentials
                let response = try await authService.validateUser(
                    userId: userId,
                    password: password,
                    entityId: entityId
                )

                guard response.Result else {
                    uiState.showError(response.Description ?? "Invalid credentials")
                    return
                }
                

                // 2️⃣ Get user info
                let userInfo = try await authService.getUserInfo(
                    userId: userId,
                    entityId: entityId,
                )

                // 3️⃣ Build session
                let session = UserSession(
                    userId: userInfo.userId,
                    userName: userInfo.userName,
                    workerName: userInfo.workerName,
                    personnelNumber: userInfo.personnelNumber,
                    userType: userInfo.userType
                )

                // 4️⃣ Save session
                sessionManager.login(with: session)

//                isLoading = false
                uiState.showSuccess("Logged in Successfully 🎉")
                onSuccess()

            } catch {
//                isLoading = false
                uiState.showError("Something went wrong. Please try again.")
            }
        }
    }
}
    
    


   
    









