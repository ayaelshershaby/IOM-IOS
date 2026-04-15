//
//  UserDTO.swift
//  IOMiOS
//
//  Created by tmkn macpro on 08/02/2026.
//

struct UserDTO: Decodable {
    let dataAreaId: String
    let UserId: String
    let UserType: String
    let UserName: String
    let WorkerName: String?
    let PaswordExist: String?
    let Worker_FK_PersonnelNumber: String?
    let DirPerson_FK_PartyNumber: String?
}
