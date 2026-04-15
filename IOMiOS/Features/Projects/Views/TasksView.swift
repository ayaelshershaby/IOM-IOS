//
//  TasksView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI


struct TasksView: View {
    let viewType: TaskViewType
    let projects: [Project]?
    
    
    @StateObject private var viewModel: TasksViewModel
    @State private var selectedFilter: TaskFilter = .all
    
    @State private var selectedProject: Project? = nil


    // ✅ Custom init
    init(
        viewType: TaskViewType,
        projects: [Project]?,
        viewModel: TasksViewModel
    ) {
        self.viewType = viewType
        self.projects = projects
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 16) {
            // MARK: - 🔹 Tasks Filter
            TaskFilterBar(selectedFilter: $selectedFilter)
            
        ScrollView {
            LazyVStack(spacing: 16) {
                // MARK: - 🔹 Projects DropDown List
                if canShowProjectDropdown, let projects = projects {
                    ProjectDropdownView(
                        projects: projects,
                        selectedProject: $selectedProject
                    )
                }
                // MARK: - 🔹 Tasks List
                ForEach(
                    filteredTasks(
                        tasks: viewModel.tasks,
                        filter: selectedFilter,
                        project: selectedProject
                    )
                ) { task in
                    NavigationLink {
                        TaskDetailsView(
                            taskItem: task,
                            viewModel: viewModel)
                    } label: {
                        TaskCardView(task: task)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
            
            
            
        }

    }
        .task {
           await viewModel.loadTasks( viewType: viewType)
        }
        .navigationTitle(LocalizedStringKey(screenTitle))
        .navigationBarTitleDisplayMode(.inline)
        // MARK: - 🔹 Add Task for Project
        .toolbar {
            if canAddTask {
                NavigationLink {
                    if case .projectTasks(let project) = viewType {
                        AddTaskView(projectId: project.id)
                    }
                } label: {
                    Image(systemName: "plus")
                }
            }
        }


    }
    
    // MARK: - 🔹 Filter Task func
    func filteredTasks(
        tasks: [TaskItem],
        filter: TaskFilter,
        project: Project?
    ) -> [TaskItem] {

        let statusFiltered: [TaskItem]

        switch filter {
        case .all:
            statusFiltered = tasks
        case .completed:
            statusFiltered = tasks.filter { $0.status == .completed }
        case .open:
            statusFiltered = tasks.filter { $0.status == .created }
        case .underReview:
            statusFiltered = tasks.filter { $0.status == .inReview }
        }

        // 🔹 Project filtering
        guard let project = project else {
            return statusFiltered
        }

        return statusFiltered.filter { $0.projectId == project.id }
    }

    // MARK: - 🔹 canAddTask func
    private var canAddTask: Bool {
        if case .projectTasks = viewType {
            return true
        }
        return false
    }
    // MARK: - 🔹 canShowProjectDropdown func
    private var canShowProjectDropdown: Bool {
        switch viewType {
        case .allTasks, .assignedToMe:
            return true
        default:
            return false
        }
    }



}

// MARK: - 🔹 Screen Title Extension
extension TasksView {

    private var screenTitle: String {
        switch viewType {
        case .allTasks:
           return  L10n.allTasks
        case .assignedToMe:
            return L10n.assignedToMe
        case .projectTasks(let project):
            return project.ProjectName
        }

    }
}








// TODO :
// Projects List DropDown List  in case of ( AllTasks - Assigned to me)
