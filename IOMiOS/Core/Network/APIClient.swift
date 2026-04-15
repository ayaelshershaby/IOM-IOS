//
//  APIClient.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import Foundation

final class APIClient{
    
    
    private let tokenInterceptor: TokenInterceptor
    // ✅ Custom session with timeout
    private let session: URLSession

    // MARK: - 🔹 Init
       init(
           tokenInterceptor: TokenInterceptor,
           session: URLSession = {
               let config = URLSessionConfiguration.default
               config.timeoutIntervalForRequest = 60
               config.timeoutIntervalForResource = 60
               return URLSession(configuration: config)
           }()
       ) {
           self.tokenInterceptor = tokenInterceptor
           self.session = session
       }
    
    // MARK: - 🔹 request
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        // Skip token refresh for getToken
        if case .getToken = endpoint {
            return try await sendRequest(endpoint)
        }
        let maxRetries = 1
        var retryCount = 0

        while true {
            do {
                return try await sendRequest(endpoint)
            } catch NetworkError.unauthorized {
                guard retryCount < maxRetries else { throw NetworkError.unauthorized }
                retryCount += 1
                // 🔁 refresh token once
                // Refresh token once safely
                try await tokenInterceptor.refreshTokenIfNeeded()
                // Retry loop will repeat
            }
        }
    }
    // MARK: - 🔹 Validate
    private func validate(response: URLResponse) throws {
        guard let http = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        if http.statusCode == 401 {
            throw NetworkError.unauthorized
        }
        guard (200...299).contains(http.statusCode) else {
            throw NetworkError.serverError(http.statusCode)
        }
    }
    
    // MARK: - 🔹 Send Request
    private func sendRequest<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        do {
            let request = try endpoint.makeURLRequest()
            print("🔹 URL:", request.url?.absoluteString ?? "nil")
            print("🔹 METHOD:", request.httpMethod ?? "")
            print("🔹 HEADERS:", request.allHTTPHeaderFields ?? [:])

            let (data, response) = try await session.data(for: request)
            
            if let http = response as? HTTPURLResponse {
                print("🔹 STATUS:", http.statusCode)
            }
            print("🔹 RAW RESPONSE:", String(data: data, encoding: .utf8) ?? "nil")
            try validate(response: response)

//            return try JSONDecoder().decode(T.self, from: data)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601   // 👈  

            return try decoder.decode(T.self, from: data)


        } catch {
            throw mapError(error)
        }
    }

    
    // MARK: - 🔹 Map Error
    private func mapError(_ error: Error) -> NetworkError {
        if let networkError = error as? NetworkError {
            return networkError
        }
        if let urlError = error as? URLError {
            switch urlError.code {
            case .timedOut:
                return .timeout
            case .notConnectedToInternet:
                return .noInternet
            default:
                return .unknown
            }
        }
    if error is DecodingError {
        return .decodingError
    }
    return .unknown
}


}

