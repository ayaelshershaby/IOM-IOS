//
//  AddTaskAttachmentRequest.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

struct AddTaskAttachmentRequest: Encodable {
    let _dataAreaId: String
    let _TaskRecId: Int
    let _attachment: AttachmentData
}

struct AttachmentData: Encodable {
    let FileName: String
    let FileExtension: String
    let FileType: String
    let FileBase64: String
}
