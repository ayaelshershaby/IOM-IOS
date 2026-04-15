//
//  TaskDTO.swift
//  IOMiOS
//
//  Created by tmkn macpro on 12/02/2026.
//

import Foundation

struct TaskDTO: Decodable {
    let dataAreaId: String
    let ProjId: String
    let ProjectName: String
    let TechnicalManagerPersonnelNumber: String?
    let TaskRecId: Int
    let Qty: Int
    let ProjectManagerName: String
    let TaskTypeName: String
    let TechnicalManagerName: String
    let WorkflowTaskStatus: String
    let AssigneeName: String
    let ToDate: Date
    let AssigneePersonnelNumber: String
    let FromDate: Date
    let TaskName: String
    let TaskWBSId: String
    let TaskType: String
    let TransType: String
    let DueDate: Date
    let ItemId: String
    let ProjectManagerPersonnelNumber: String?
    let EstimatedHours: Double
    let TaskTableTableId: Int
}


extension TaskDTO {
    func toDomain() -> TaskItem {
        TaskItem(
            id: TaskRecId,
            title: TaskName,
            projectId: ProjId,
            projectName: ProjectName,
            status: TaskStatus(rawValue: WorkflowTaskStatus) ?? .unknown,
            dueDate: DueDate,
            technicalManager: TechnicalManagerName,
            projectManager: ProjectManagerName,
            taskType: TaskTypeName
        )
    }
}
