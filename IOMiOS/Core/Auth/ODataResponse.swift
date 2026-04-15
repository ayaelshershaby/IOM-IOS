//
//  ODataResponse.swift
//  IOMiOS
//
//  Created by tmkn macpro on 08/02/2026.
//

struct ODataResponse<T: Decodable>: Decodable {
    let value: [T]
}
