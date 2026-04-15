//
//  TaskInfoRow.swift
//  IOMiOS
//
//  Created by tmkn macpro on 08/02/2026.
//

import SwiftUI

// MARK: - 🔹 Task Info Row
struct TaskInfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack(spacing: 6) {
            Text(l10n: title)
                .font(.caption2)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)

            Text("•")
                .font(.caption)
                .foregroundStyle(.tertiary)

            Text(value)
                .font(.caption)
                .foregroundStyle(.secondary)

            Spacer()
        }
    }
}

