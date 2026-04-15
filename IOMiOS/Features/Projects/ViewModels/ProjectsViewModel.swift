//
//  ProjectsViewModel.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import Foundation
import Combine


@MainActor
final class ProjectsViewModel: ObservableObject {
    private let uiState: UIStateManager
    @Published var projects: [Project] = []
//    @Published var isLoading = false
//    @Published var errorMessage: String?
    
    private let projectService: ProjectServiceProtocol
    private let sessionManager: SessionManager

    
    init(projectService: ProjectServiceProtocol,
         uiState: UIStateManager,
         sessionManager: SessionManager) {
        self.projectService = projectService
        self.sessionManager = sessionManager
        self.uiState = uiState
    }
    
 // MARK: - 🔹 Get Projects
    func loadProjects() {
        guard projects.isEmpty else { return }
        guard let user = sessionManager.user else {
            uiState.showError("No active session")
            return
        }
        guard let entity = loadSelectedEntity() else {
            uiState.showError("No selected entity")
            return
        }
   
        uiState.startLoading()
        Task {
            do {
                let projects = try await projectService.getProjects(
                    userType: user.userType,
                    entityId: entity.id,
                    personnelNumber: user.personnelNumber
                )
                self.projects = projects
                uiState.state = .idle
          
            } catch {
                uiState.showError("Failed to load projects")
            }
        }
    }
    
    // MARK: - 🔹 Load Saved Entity
    private func loadSelectedEntity() -> LegalEntity? {
        guard
            let data = UserDefaults.standard.data(
                forKey: LegalEntityDefaultsKeys.selectedLegalEntity
            ),
            let entity = try? JSONDecoder().decode(
                LegalEntity.self,
                from: data
            )
        else { return nil }

        return entity
    }

}




