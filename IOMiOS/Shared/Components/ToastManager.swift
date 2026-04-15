//
//  ToastManager.swift
//  IOMiOS
//
//  Created by tmkn macpro on 31/01/2026.
//
import Foundation
import Combine

@MainActor
final class ToastManager: ObservableObject {
    static let shared = ToastManager()
    @Published var message: String?
    @Published var type: ToastType = .info
    
    func show(_ message: String, type: ToastType = .info) {
        self.message = message
        self.type = type
        
        //  Disappear After 3 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            self.message = nil
        }
    }
}

enum ToastType {
    case success, error, info
}
