//
//  Endpoint.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//


import Foundation

enum Endpoint {

    // MARK: - Auth
    case getToken(config: AppConfig)
    case validateUser(userId: String, password: String, entityId: String)
    case getUserInfo(userId: String, entityId: String)
    case getLegalEntities
    // MARK: - Projects
    case getProjectsByRole(userType: UserType, entityId: String, personnelNumber: String)

    // MARK: - Tasks
    case getTasks(filters: [String])
    case addTaskAttachment(request: AddTaskAttachmentRequest)
    case submitTaskWorkflow(
        taskRecId: Int,
        comment: String,
        entityId: String,
        personnelNumber: String
    )


}

// MARK: - URL
extension Endpoint {

    var url: URL? {
        switch self {

        case .getToken(let config):
            return URL(
                string: "https://login.windows.net/\(config.tenantId)/oauth2/token"
            )

        case .validateUser:
            guard let baseURL = TokenStorage().loadConfig()?.baseUrl else {
                return nil
            }
            return URL(
                string: "\(baseURL)/API/services/TMK_IOM_AppGeneralSevGrp/TMK_IOM_AppGeneralServ/validateUserCred"
            )
            
      
        case .getLegalEntities:
            guard let baseURL = TokenStorage().loadConfig()?.baseUrl else {
                return nil
            }
            return URL(
                string: "\(baseURL)/data/Companies"
            )
            
       //  User Info URL
        case .getUserInfo(_, _):
            guard let baseURL = TokenStorage().loadConfig()?.baseUrl else {
                return nil
            }
            return URL(
                string: "\(baseURL)/data/TMK_IOM_AppUsers"
            )
            // MARK: -  getProjectsByRole URL
        case .getProjectsByRole(let userType, _, _):

            guard let baseURL = TokenStorage().loadConfig()?.baseUrl else {
                return nil
            }

            let path: String

            switch userType {
            case .user:
                path = "/api/services/TMK_IOM_AppGeneralSevGrp/TMK_IOM_AppTasksServ/GetProjectListByAssignee"
                
            case .technicalManager:
                path = "/api/services/TMK_IOM_AppGeneralSevGrp/TMK_IOM_AppTasksServ/GetProjectListByTechnicalManager"
                
            case .projectManager, .admin:
                path = "/api/services/TMK_IOM_AppGeneralSevGrp/TMK_IOM_AppTasksServ/GetProjectListByProjectManagerAll"
            case .unknown:
                return nil
            }

            return URL(string: "\(baseURL)\(path)")

        // MARK: -  getTasks URL
        case .getTasks:
            guard let baseURL = TokenStorage().loadConfig()?.baseUrl else {
                return nil
            }
            return URL(string: "\(baseURL)/data/TMK_IOM_AppProjectTasksDetails")

       // MARK: - AddTaskAttachment URL
        case .addTaskAttachment:
            guard let baseURL = TokenStorage().loadConfig()?.baseUrl else {
                return nil
            }
            return URL(string: "\(baseURL)/api/services/TMK_IOM_AppGeneralSevGrp/TMK_IOM_AppTasksServ/addTaskAttachment")

            
       // MARK: - SubmitTaskWorkflow URL
        case .submitTaskWorkflow:
            guard let baseURL = TokenStorage().loadConfig()?.baseUrl else {
                return nil
            }
            return URL(string: "\(baseURL)/api/services/TMK_IOM_AppGeneralSevGrp/TMK_IOM_AppTasksServ/SubmitTaskWorkflow")


        }
        
    }
}

// MARK: - HTTP Method
extension Endpoint {

    var method: String {
        switch self {
        case .getToken,
         .validateUser,
         .getProjectsByRole,
         .addTaskAttachment,
         .submitTaskWorkflow:
            return "POST"
       
        case .getLegalEntities,
            .getUserInfo,
            .getTasks:
            return "GET"
        
        }
    }
}

// MARK: - Headers
extension Endpoint {

    var headers: [String: String] {
        switch self {
            
        case .getToken:
            return ["Content-Type": "application/x-www-form-urlencoded"]
            
        default:
            var headers: [String: String] = [:]
                if let token = TokenStorage().loadToken() {
                    headers["Authorization"] = "Bearer \(token)"
                }
                headers["Accept"] = "application/json"
                headers["OData-Version"] = "4.0"
                headers["OData-MaxVersion"] = "4.0"
                headers["User-Agent"] = "IOM-iOS-App"
            
            return headers

        }
    }
}

// MARK: - queryItems
extension Endpoint {
    var queryItems: [URLQueryItem]? {
        var items: [URLQueryItem] = []

        if isCrossCompany {
            items.append(URLQueryItem(name: "cross-company", value: "true"))
        }

        switch self {
            // MARK: - UserInfo QueryParams
        case .getUserInfo(let userId,let entityId):
            items.append(
                URLQueryItem(
                    name: "$filter",
                    value: "UserId eq '\(userId)' and dataAreaId eq '\(entityId)'"
                )
            )
            // MARK: - Tasks QueryParams
          case .getTasks(let filters):
            let filterQuery = filters.joined(separator: " and ")

            items.append(
                URLQueryItem(name: "$filter", value: filterQuery)
            )
            
        default:
            break
        }

        return items.isEmpty ? nil : items
    }
}


// MARK: - isCrossCompany
extension Endpoint {
    var isCrossCompany: Bool {
        switch self {
        case .getToken,
             .getLegalEntities,
             .validateUser:
            return false
        default:
            return true
        }
    }
}



// MARK: - Body
extension Endpoint {
    var body: Data? {
        switch self {

        case .getToken(let config):
            let params = [
                "grant_type": "client_credentials",
                "client_id": config.clientId,
                "client_secret": config.clientSecret,
                "resource": config.baseUrl
            ]
            return params
                .map { "\($0.key)=\($0.value)" }
                .joined(separator: "&")
                .data(using: .utf8)

            
        case .validateUser(let userId, let password, let entityId):
            let body: [String: String] = [
                "_dataAreaId":entityId,
                "_userId":userId,
                "_password":password
              
            ]
            return try? JSONEncoder().encode(body)
            
        case .getProjectsByRole(let userType, let entityId, let personnelNumber):
            let body: [String: String] = [
                "_dataAreaId": entityId,
                "_personnelNumber": userType == .admin ? "" :personnelNumber
            ]
            return try? JSONEncoder().encode(body)
            
        // MARK: - Submit Task Workflow Body
        case .submitTaskWorkflow(let taskRecId, let comment,let entityId, let personnelNumber):
            let request = SubmitTaskWorkflowRequest(
                   _dataAreaId: entityId,
                   _personnelNumber: personnelNumber,
                   _TaskRecId: taskRecId,
                   _comment: comment
               )
               return try? JSONEncoder().encode(request)
            
        // MARK: - Add Attachment Body
        case .addTaskAttachment(let request):
            return try? JSONEncoder().encode(request)

        default:
            return nil
        }
    }
}

// MARK: - URLRequest Builder
extension Endpoint {

    func makeURLRequest() throws -> URLRequest {
        guard let baseURL = url else {
            throw NetworkError.invalidURL
        }
        var requestURL = baseURL
        // Add query items
        if let items = queryItems, var components = URLComponents(url: requestURL, resolvingAgainstBaseURL: false) {
            components.queryItems = items
            if let newURL = components.url {
                requestURL = newURL
            }
        }

        var request = URLRequest(url: requestURL)
        request.httpMethod = method
        request.httpBody = body

        headers.forEach {
            request.setValue($0.value, forHTTPHeaderField: $0.key)
        }

        
        // 🔍 DEBUG
            print("🔹 URL:", request.url?.absoluteString ?? "nil")
            print("🔹 METHOD:", request.httpMethod ?? "")
            print("🔹 HEADERS:", request.allHTTPHeaderFields ?? [:])
            if let body = request.httpBody {
                print("🔹 BODY:", String(data: body, encoding: .utf8) ?? "")
            }
        return request
    }
}













