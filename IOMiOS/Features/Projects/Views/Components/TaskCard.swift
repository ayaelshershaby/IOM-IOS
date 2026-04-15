//
//  TaskCard.swift
//  IOMiOS
//
//  Created by tmkn macpro on 08/02/2026.
//

import SwiftUI

// MARK: - 🔹 TaskCard
struct TaskCardView: View {
    let task: TaskItem

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {

            // MARK: - 🔹 Title + Status
            HStack(alignment: .top) {
                Text(task.title)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.primary)
                Spacer()
                StatusBadge(status: task.status)
            }
            // MARK: - 🔹 Due Date
            HStack(spacing: 6) {
                Image(systemName: "calendar")
                Text(task.dueDate, style: .date)
            }
            .font(.subheadline)
            .foregroundStyle(task.isOverdue ? .red : .secondary)

            // MARK: - 🔹 Managers
            VStack(alignment: .leading, spacing: 4) {
                
                TaskInfoRow(title: L10n.tech, value: task.technicalManager)
                TaskInfoRow(title: L10n.pm, value: task.projectManager)
            }
            .font(.caption)
            .foregroundStyle(.secondary)
            Divider()
                .opacity(0.8)

            // MARK: - 🔹 Footer meta
            HStack {
                Text("ID \(task.id)")
                Spacer()
                Text(task.taskType)
            }
            .font(.caption2)
            .foregroundStyle(.tertiary)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(.ultraThinMaterial)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 24)
                .stroke(Color.white.opacity(0.15))
        )
    }
}
//#Preview {
//    TaskCard()
//}
