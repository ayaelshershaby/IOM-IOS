//
//  ProjectDropdownView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 15/02/2026.
//

import SwiftUI

struct ProjectDropdownView: View {

    let projects: [Project]
    @Binding var selectedProject: Project?

    var body: some View {
        Menu {
            Button("All Projects") {
                selectedProject = nil
            }

            ForEach(projects) { project in
                Button(project.ProjectName) {
                    selectedProject = project
                }
            }
        } label: {
            HStack {
                Text(selectedProject?.ProjectName ?? "All Projects")
                    .font(.subheadline)

                Spacer()

                Image(systemName: "chevron.down")
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)
        }
    }
}
