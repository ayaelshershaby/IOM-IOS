//
//  Project.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//
import Foundation

//struct Project: Identifiable, Hashable, Equatable, Codable{

struct Project: Identifiable, Decodable, Hashable{
    var id: String { ProjId }

    let ProjId: String
    let ProjectName: String
    let ProjectManagerPersonnelNumber: String
    let ProjectManagerName: String
}
