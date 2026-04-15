//
//  APIError.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//


enum NetworkError: Error {
    case invalidURL
    case unauthorized
    case invalidResponse
    case serverError(Int)
    case decodingError
    case emptyResponse
    case timeout
    case noInternet
    case unknown
}



import Foundation

extension NetworkError {
    
    var userMessage: String {
        switch self {
        case .invalidURL:
            return "Invalid server URL."

        case .unauthorized:
            return "Your session has expired. Please login again."

        case .invalidResponse:
            return "Invalid response from server."

        case .serverError(let code):
            return "Server error (\(code)). Please try again later."

        case .decodingError:
            return "Failed to read data from server."

        case .emptyResponse:
            return "No data available."

        case .timeout:
            return "Server timeout error"
        case .noInternet:
            return "No Internet Error"
        case .unknown:
            return "Unknown Error"
        }
    }
}

