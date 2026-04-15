//
//  TaskService.swift
//  IOMiOS
//
//  Created by tmkn macpro on 12/02/2026.
//
// MARK: - 🔹 Tasks Service Protocol
protocol TasksServiceProtocol {
    func getTasks(
        dataAreaId: String,
        personnelNumber: String,
        userType: UserType,
        viewType: TaskViewType
    ) async throws -> [TaskItem]
    
    
  func submitWorkflow(
    dataAreaId: String,
    personnelNumber: String,
    taskRecId: Int,
    comment: String
    ) async throws -> SubmitTaskWorkflowResponse
    
    func addAttachment (request: AddTaskAttachmentRequest) async throws -> SubmitTaskWorkflowResponse
}

final class TasksService: TasksServiceProtocol {
   

    private let apiClient: APIClient

    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }
    // MARK: - 🔹 Get Tasks
    func getTasks(
        dataAreaId: String,
        personnelNumber: String,
        userType: UserType,
        viewType: TaskViewType
    ) async throws -> [TaskItem] {

        var filters: [String] = []
        filters.append("dataAreaId eq '\(dataAreaId)'")

        switch viewType {

        case .assignedToMe:
            filters.append("AssigneePersonnelNumber eq '\(personnelNumber)'")

        case .allTasks:
            addRoleFilter(&filters, userType: userType, personnelNumber: personnelNumber)

        case .projectTasks(let project):
            filters.append("ProjId eq '\(project.ProjId)'")
            addRoleFilter(&filters, userType: userType, personnelNumber: personnelNumber)
        }
        print("=============================")
        print(filters)
        print("=============================")
        
        let response: ODataResponse<TaskDTO> =
            try await apiClient.request(
                .getTasks(filters: filters)
            )

        return response.value.map { $0.toDomain() }
    }

 
    // MARK: - 🔹 Add RoleFilter
    private func addRoleFilter(
        _ filters: inout [String],
        userType: UserType,
        personnelNumber: String
    ) {
        switch userType {

        case .projectManager:
            filters.append("ProjectManagerPersonnelNumber eq '\(personnelNumber)'")

        case .technicalManager:
            filters.append("TechnicalManagerPersonnelNumber eq '\(personnelNumber)'")

        case .user:
            filters.append("AssigneePersonnelNumber eq '\(personnelNumber)'")

        case .admin:
            break
        case .unknown:
            break
        }
    }
    
    // MARK: - 🔹 Submit Task Workflow
    func submitWorkflow(
        dataAreaId: String,
        personnelNumber: String,
        taskRecId: Int,
        comment: String
    ) async throws -> SubmitTaskWorkflowResponse {

        let endpoint = Endpoint.submitTaskWorkflow(
            taskRecId: taskRecId,
            comment: comment,
            entityId: dataAreaId,
            personnelNumber: personnelNumber
        )

        return try await apiClient.request(endpoint)
    }

//    MARK: - 🔹 Add Task Attachment
    func addAttachment(request: AddTaskAttachmentRequest) async throws -> SubmitTaskWorkflowResponse {

        let endpoint = Endpoint.addTaskAttachment(request: request)
        let response: SubmitTaskWorkflowResponse =
            try await apiClient.request(endpoint)

        return response
    }

    

}
