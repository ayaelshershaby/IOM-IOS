//
//  TaskDetailsView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//


import SwiftUI

struct TaskDetailsView: View {

    let taskItem: TaskItem

    @State private var comment: String = ""
    @StateObject var viewModel: TasksViewModel
    @EnvironmentObject var router: AppRouter

    @State private var selectedImage: UIImage?
    @State private var showImagePicker = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                TaskDetailsCard(task: taskItem)

                // MARK: - Workflow Section
                VStack(spacing: 20) {
                    // MARK: - Comment
                if canSubmitWorkflow {
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text(l10n: L10n.comment)
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        TextField(LocalizedStringKey(L10n.writeComment), text: $comment, axis: .vertical)
                            .lineLimit(3...5)
                            .padding(12)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(.secondarySystemBackground))
                            )
                    }

                    // MARK: - Submit Workflow (Primary)
                        Button {
                            Task {
                                   let success = await viewModel.submitTaskWorkflow(
                                    taskId: taskItem.id,
                                       comment: comment
                                   )

                                   if success {
                                       DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                           router.flow = .main
                                       }
                                   }
                               }
                        } label: {
                            Text(l10n: L10n.submitWorkflow)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.IOMPrimary)
                                .foregroundColor(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .shadow(color: Color.IOMPrimary.opacity(0.25), radius: 6, y: 3)
                        }
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }

                    Divider().padding(.vertical, 4)

                    // MARK: - Add Attachment (Secondary)
                    Button {
                        showImagePicker = true
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "paperclip")
                            Text(l10n: L10n.addAttachment)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .foregroundColor(Color.IOMPrimary)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.IOMPrimary, lineWidth: 1.5)
                        )
                    }
                    .sheet(isPresented: $showImagePicker) {
                        ImagePicker(image: $selectedImage)
                    }
                    .onChange(of: selectedImage) { image in
                        if let image {
                            Task {
                                await viewModel.addTaskAttachment(
                                    image: image,
                                    taskRecId: taskItem.id
                                )
                            }
                        }
                    }
                }
                .animation(.easeInOut, value: canSubmitWorkflow)



            }
            .padding()
        }
        .navigationTitle(LocalizedStringKey(L10n.taskDetails))
        .navigationBarTitleDisplayMode(.inline)
    }
 
    private var canSubmitWorkflow: Bool {
        taskItem.status == .created
    }


}

// MARK: - TaskDetailsCard
struct TaskDetailsCard: View {

    let task: TaskItem

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            // MARK: - Title
            HStack {
                Text(task.title)
                    .font(.title3.bold())

                Spacer()

                StatusBadge(status: task.status)
            }

            Divider()

            // MARK: - Managers
            infoRow(title: L10n.projectName, value: task.projectName)
            infoRow(title: L10n.technicalManager, value: task.technicalManager)
            infoRow(title: L10n.projectManager, value: task.projectManager)

            Divider()

            // MARK: - Task Info
            infoRow(title: L10n.taskId, value: "\(task.id)")
            infoRow(title: L10n.taskType, value: task.taskType)

            Divider()
            
            // MARK: - Due Date
            HStack {
                Text(l10n:L10n.dueDate)
                    .foregroundColor(.secondary)

                Spacer()

                Text(task.dueDate.formatted(date: .numeric, time: .omitted))
                    .foregroundColor(.red)
                    .fontWeight(.medium)
            }

        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 10)
        )
    }

    // MARK: - Row
    private func infoRow(title: String, value: String) -> some View {
        HStack {
            Text(l10n: title)
                .foregroundColor(.secondary)

            Spacer()

            Text(value)
                .fontWeight(.regular)
        }
    }
}






#Preview {
    TaskDetailsCard(
        task: TaskItem(id: 2, title: "test", projectId: "proj id", projectName:  "test", status: TaskStatus.created, dueDate: .now, technicalManager: "eee", projectManager: "ejejejeje", taskType: "eeeeheje"),
    )
}
