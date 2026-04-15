//
//  MyWorkflowsFlowView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI

struct MyWorkflowsFlowView: View {

    var body: some View {
        NavigationStack {
            MyWorkflowsView()
        }
    }
}


#Preview {
    MyWorkflowsFlowView()
}


struct MyWorkflowsView: View {
    var body: some View {
        List {
            NavigationLink {
                Text("Testtttt")
//                TasksView(
//                    viewType: .allTasks,
//                    projects: nil
//                )
            } label: {
                Label("Tasks Assigned To Me", systemImage: "checklist")
            }

            NavigationLink {
                Text("Testtttt 2")
//                TasksView(viewType: .allTasks, projects: nil,
//                )
            } label: {
                Label("All Workflows", systemImage: "square.stack.3d.up")
            }
        }
        .navigationTitle(LocalizedStringKey(L10n.myWorkflow))
    }
}
