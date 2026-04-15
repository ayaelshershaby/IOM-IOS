//
//  TaskStatusBadge.swift
//  IOMiOS
//
//  Created by tmkn macpro on 08/02/2026.
//

import SwiftUI

// MARK: - 🔹 Task Status Badge
struct StatusBadge: View {
    let status: TaskStatus
    var body: some View {
        Text(status.title)
            .font(.caption.bold())
            .padding(.horizontal, 14)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(status.color.gradient)
            )
            .foregroundStyle(.white)
    }
}


