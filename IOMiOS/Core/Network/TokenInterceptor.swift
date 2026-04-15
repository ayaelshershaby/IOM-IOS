//
//  TokenInterceptor.swift
//  IOMiOS
//
//  Created by tmkn macpro on 29/01/2026.
//

import Foundation

final class TokenInterceptor {

    // MARK: - Singleton
    static let shared = TokenInterceptor()

    // MARK: - Dependencies (Injected later)
    private var authService: AuthService!
    private let storage: TokenStorage

    // MARK: - Refresh State
    private var isRefreshing = false
    private var continuations: [CheckedContinuation<Void, Error>] = []

    // MARK: - Init
    private init(storage: TokenStorage = TokenStorage()) {
        self.storage = storage
    }

    // MARK: - Configuration (called once at app start)
    func configure(authService: AuthService) {
        self.authService = authService
    }

    // MARK: - Refresh Token Logic
    func refreshTokenIfNeeded() async throws {

        // If refresh is already running → wait
        if isRefreshing {
            try await withCheckedThrowingContinuation { cont in
                continuations.append(cont)
            }
            return
        }

        guard let config = storage.loadConfig() else {
            return
        }

        isRefreshing = true
        defer { isRefreshing = false }

        do {
            try await authService.getToken(from: config)

            continuations.forEach { $0.resume() }
            continuations.removeAll()

        } catch {
            continuations.forEach { $0.resume(throwing: error) }
            continuations.removeAll()
            throw error
        }
    }
}




//final class TokenInterceptor{
//    
////    static let shared = TokenInterceptor()
////
////    private var authService: AuthService!
////
////    private init() {}
////
////    func configure(authService: AuthService) {
////        self.authService = authService
////    }
////
//    
//    
//
//    static let shared = TokenInterceptor(authService: AuthService())
//
//       private let storage: TokenStorage
//       private let authService: AuthService
//
//       private init(
//           storage: TokenStorage = TokenStorage(),
//           authService: AuthService
//       ) {
//           self.storage = storage
//           self.authService = authService
//       }
//
////    static let shared = TokenInterceptor()
//    
////    private let storage = TokenStorage()
////    private let authService = AuthService() // أو inject من App
//
//    private var isRefreshing = false
//    private var continuations: [CheckedContinuation<Void, Error>] = []
//
//
//
//    func refreshTokenIfNeeded() async throws {
//        if isRefreshing {
//            try await withCheckedThrowingContinuation { cont in
//                continuations.append(cont)
//            }
//            return
//        }
//
//        guard let config = storage.loadConfig() else { return }
//
//        isRefreshing = true
//        defer { isRefreshing = false }
//
//        do {
//            try await authService.getToken(from: config)
//            continuations.forEach { $0.resume() }
//            continuations.removeAll()
//        } catch {
//            continuations.forEach { $0.resume(throwing: error) }
//            continuations.removeAll()
//            throw error
//        }
//    }
//}
