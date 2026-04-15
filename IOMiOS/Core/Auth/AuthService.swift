//
//  AuthService.swift
//  IOMiOS
//
//  Created by tmkn macpro on 31/01/2026.
//

import Foundation

final class AuthService {
    
    private let apiClient: APIClient
       private let storage: TokenStorage

       init(
           apiClient: APIClient,
           storage: TokenStorage = TokenStorage()
       ) {
           self.apiClient = apiClient
           self.storage = storage
       }

//    private let apiClient = APIClient()
//    private let storage = TokenStorage()
    
    // MARK: - 🔹 Get Token
    func getToken(from config: AppConfig) async throws {

        let response: TokenResponse =
            try await apiClient.request(.getToken(config: config))

        storage.saveToken(response.access_token)
        storage.saveConfig(config)
    }
    
    // MARK: - 🔹 Get Legal Entities
    func getLegalEntities() async throws -> [LegalEntity] {
        let response: ODataResponse<LegalEntityDTO> =
            try await apiClient.request(.getLegalEntities)

        return response.value.map {
            LegalEntity(
                id: $0.DataArea,
                name: $0.Name
            )
        }
    }


    
    // MARK: - 🔹 Validate User
    func validateUser(
        userId: String,
        password: String,entityId: String ) async throws -> ValidateUserResponse {
    
         return try await apiClient.request(
            .validateUser(userId: userId, password: password, entityId:entityId)
        )
    }
    
    // MARK: - 🔹 User Info
    func getUserInfo(
        userId: String,
        entityId: String
    ) async throws -> UserSession {

        let response: ODataResponse<UserDTO> =
            try await apiClient.request(
                .getUserInfo(userId: userId, entityId: entityId)
            )

        guard let user = response.value.first else {
            throw NetworkError.emptyResponse
        }

        return UserSession(
            userId: user.UserId,
            userName: user.UserName,
            workerName: user.WorkerName ?? "",
            personnelNumber: user.Worker_FK_PersonnelNumber ?? "",
            userType: UserType(rawValue: user.UserType)
            ?? .unknown
        )
    }

    
    
    
}











    

    

  
