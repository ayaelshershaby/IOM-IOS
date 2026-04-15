//
//  AddNewTaskView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI

struct AddTaskView: View {
    let projectId: String

    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var assignToMe = false

    var body: some View {
        Form {
            Section(header: Text("Task Info")) {
                TextField("Task title", text: $title)
                Toggle("Assign to me", isOn: $assignToMe)
            }

            Section {
                Button("Save Task") {
                    saveTask()
                }
                .disabled(title.isEmpty)
            }
        }
        .navigationTitle("New Task")
    }

    private func saveTask() {
        // API call later
        print("Saving task for project \(projectId)")
        dismiss()
    }
}



