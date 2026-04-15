//
//  UploadConfigViewModel.swift
//  IOMiOS
//
//  Created by tmkn macpro on 31/01/2026.
//

import Foundation
import Combine

@MainActor
final class UploadConfigViewModel: ObservableObject {

    // UI State
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var successMessage: String?

    private let configLoader = ConfigLoader()
    private let authService: AuthService
    
    init(authService: AuthService) {
           self.authService = authService
    }
    func handleSelectedFile(data: Data) {

        do {
            // 1️⃣ Decode & validate JSON
            let config = try configLoader.load(from: data)

            // 2️⃣ Call get token API
            isLoading = true
            errorMessage = nil
            successMessage = nil

            Task {
                do {
                    try await authService.getToken(from: config)

                    isLoading = false
                    successMessage = "Configuration uploaded successfully 🎉"

                } catch {
                    isLoading = false
                    errorMessage = "Failed to get token"
                }
            }

        } catch {
            errorMessage = "Invalid configuration file"
        }
    }
}


