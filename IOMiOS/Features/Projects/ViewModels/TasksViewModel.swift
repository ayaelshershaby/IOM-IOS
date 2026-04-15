//
//  TasksViewModel.swift
//  IOMiOS
//
//  Created by tmkn macpro on 12/02/2026.
//

import Combine
import Foundation
import UIKit

@MainActor
final class TasksViewModel: ObservableObject {
    private let uiState: UIStateManager

    @Published var tasks: [TaskItem] = []
    
    private var currentViewType: TaskViewType?
    private var lastLoadedContext: String?




    private let tasksService: TasksServiceProtocol
    private let sessionManager: SessionManager

    init(tasksService: TasksServiceProtocol,
         sessionManager: SessionManager,
         uiState: UIStateManager) {
        self.tasksService = tasksService
        self.sessionManager = sessionManager
        self.uiState = uiState
    }
    
    // MARK: - 🔹 Get Tasks
    func loadTasks(viewType: TaskViewType) async{

            currentViewType = viewType
            let key = viewType.contextKey
            guard lastLoadedContext != key else { return }
             lastLoadedContext = key
            
            guard let user = sessionManager.user else {
                uiState.showError("No active session")
                return
            }

            guard let entity = loadSelectedEntity() else {
                uiState.showError("No selected entity")
                return
            }

             uiState.startLoading("Loading tasks...")
            
                do {
                    let result = try await tasksService.getTasks(
                        dataAreaId: entity.id,
                        personnelNumber: user.personnelNumber,
                        userType: user.userType,
                        viewType: viewType
                    )
                    self.tasks = result
                    uiState.showSuccess("Tasks Loaded")

                } catch {
                    uiState.showError("Failed to load tasks")
                }
            
        }
    
    // MARK: - 🔹 Load Saved Entity
        private func loadSelectedEntity() -> LegalEntity? {
            guard
                let data = UserDefaults.standard.data(
                    forKey: LegalEntityDefaultsKeys.selectedLegalEntity
                ),
                let entity = try? JSONDecoder().decode(
                    LegalEntity.self,
                    from: data
                )
            else { return nil }

            return entity
        }
    
    // MARK: - 🔹 Submit Task Workflow
    func submitTaskWorkflow(taskId: Int, comment: String) async -> Bool {
        
        guard let user = sessionManager.user else {
            uiState.showError("No active session")
            return false
        }
        guard let entity = loadSelectedEntity() else {
            uiState.showError("No selected entity")
            return false
        }
        uiState.startLoading("Submitting ...")

        do {
            let response = try await tasksService.submitWorkflow(
                dataAreaId: entity.id,
                personnelNumber: user.personnelNumber,
                taskRecId: taskId,
                comment: comment
            )
            
            if response.Result {
                uiState.showSuccess("Workflow submitted")
                if let currentViewType {
                    invalidate(viewType: currentViewType)
                }
                return true
            } else {
                uiState.showError(response.Description)
                return false
            }

        } catch {
            uiState.showError("Submission failed")
            return false
        }
        
    }

    // MARK: - 🔹 Add Task Attachment
    func addTaskAttachment(image: UIImage, taskRecId: Int) async {

        guard let user = sessionManager.user,
              let entity = loadSelectedEntity()
        else {
            uiState.showError("Missing data")
            return
        }

        uiState.startLoading("Preparing image...")

        
        let attachment = await Task.detached(priority: .userInitiated) { [self] in
            return await self.buildAttachment(from: image, taskRecId: taskRecId)
        }.value


        guard let attachment else {
            uiState.showError("Unsupported image")
            return
        }

        uiState.startLoading("Uploading...")

        let request = AddTaskAttachmentRequest(
            _dataAreaId: entity.id,
            _TaskRecId: taskRecId,
            _attachment: AttachmentData(
                FileName: attachment.fileName,
                FileExtension: attachment.fileExtension.lowercased(),
                FileType: attachment.fileType,
                FileBase64: attachment.base64
            )
        )

        do {
            let response = try await tasksService.addAttachment(request: request)

            if response.Result {
                uiState.showSuccess("Attachment added")
                if let currentViewType {
                    invalidate(viewType: currentViewType)
                }

            } else {
                uiState.showError(response.Description)
            }

        } catch {
            print("❌ Upload Error:", error)
            uiState.showError("Upload failed")
        }
    }

   
    // MARK: - 🔹 Resize Image
    func resizeImage(_ image: UIImage, maxDimension: CGFloat = 1200) -> UIImage {

        let originalSize = image.size
        let maxSide = max(originalSize.width, originalSize.height)

        // لو الصورة أصلاً صغيرة → متلمسهاش
        guard maxSide > maxDimension else { return image }

        let scaleRatio = maxDimension / maxSide
        let newSize = CGSize(
            width: originalSize.width * scaleRatio,
            height: originalSize.height * scaleRatio
        )

        let format = UIGraphicsImageRendererFormat()
        format.scale = 1

        let renderer = UIGraphicsImageRenderer(size: newSize, format: format)

        return renderer.image { _ in
            image.draw(in: CGRect(origin: .zero, size: newSize))
        }
    }

    
    // MARK: - 🔹 build Attachment Info
    func buildAttachment(from image: UIImage, taskRecId: Int) -> AttachmentInfo? {

        let fileName = "Task_\(taskRecId)_\(Int(Date().timeIntervalSince1970))"

        let resized = resizeImage(image)

        guard let jpegData = resized.jpegData(compressionQuality: 0.6) else {
            return nil
        }

        print("📦 Image Size (KB):", jpegData.count / 1024)

        return AttachmentInfo(
            fileName: fileName,
            fileExtension: "JPG",
            fileType: "Image",
            base64: jpegData.base64EncodedString()
        )
    }
    
    // MARK: - 🔹 Force Loading the tasks again if there is any changes happened to the tasks
    func invalidate(viewType: TaskViewType) {
        lastLoadedContext = nil
    }

}
