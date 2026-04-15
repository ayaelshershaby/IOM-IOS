//
//  SubmitTaskWorkflowRequest.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

struct SubmitTaskWorkflowRequest: Encodable {
    let _dataAreaId: String
    let _personnelNumber: String
    let _TaskRecId: Int
    let _comment: String
}
