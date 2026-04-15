//
//  ProjectsService.swift
//  IOMiOS
//
//  Created by tmkn macpro on 07/02/2026.
//

protocol ProjectServiceProtocol {
    func getProjects(
            userType: UserType,
            entityId: String,
            personnelNumber: String
        ) async throws -> [Project]

}

final class ProjectService: ProjectServiceProtocol {
    private let apiClient: APIClient
    
    init(
        apiClient: APIClient
    ) {
        self.apiClient = apiClient
    }

   
    
    // MARK: - 🔹 Get Projects
    func getProjects(
            userType: UserType,
            entityId: String,
            personnelNumber: String
        ) async throws -> [Project] {

            let endpoint = Endpoint.getProjectsByRole(
                userType: userType,
                entityId: entityId,
                personnelNumber: personnelNumber
            )

            let response: ProjectsResponse =
                try await apiClient.request(endpoint)

            return response.ProjectList
        }
  
     
}
