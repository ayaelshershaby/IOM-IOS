//
//  ProjectsView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI


struct ProjectsView: View {
    
    @EnvironmentObject var router: AppRouter
    @Binding var path: NavigationPath
    @StateObject private var viewModel: ProjectsViewModel

    // ✅ Custom init
    init(
        path: Binding<NavigationPath>,
        viewModel: ProjectsViewModel
    ) {
        self._path = path
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
  

            // MARK: - Main Content
            VStack(spacing: 0) {
                
                ScrollView {
                    LazyVStack(spacing: 16) {
                        
                        // ✅ Empty State
//                        if viewModel.projects.isEmpty && !viewModel.isLoading {
//                            Text("No Projects Available")
//                                .foregroundColor(.secondary)
//                                .padding(.top, 40)
//                        }

                        ForEach(viewModel.projects) { project in
                            ProjectCard(project: project)
                                .onTapGesture {
                                    path.append(
                                      ProjectRoute.tasks(
                                        viewType: .projectTasks(project: project),
                                        projects: nil)
                                    )
                                }
                        }
                    }
                    .padding()
                }
                
                bottomActionButtons
            }
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
//            .disabled(viewModel.isLoading) // 🚫 يمنع التفاعل أثناء التحميل
            
            
        .navigationTitle(LocalizedStringKey(L10n.projects))
        .navigationBarTitleDisplayMode(.large)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    router.flow = .main
                } label: {
                    Image(systemName: "chevron.left")
                }
            }
        }
        .task {
            viewModel.loadProjects()
        }
    }
    private var bottomActionButtons: some View {
        HStack(spacing: 16) {
            ActionButton(
                title: L10n.allTasks,
                icon: "checklist",
                color: .IOMPrimary){
                    path.append(
                        ProjectRoute.tasks(
                                viewType: .allTasks,
                                projects: viewModel.projects
                        )
                    )

                }
           
            ActionButton(
                title: L10n.assignedToMe,
                icon: "house",
                color: .IOMPrimary){
                    path.append(
                        ProjectRoute.tasks(
                            viewType: .assignedToMe,
                            projects: viewModel.projects
                        )
                    )


                }
                
        }
        .padding()
        .background(.ultraThinMaterial)
    }
}

 

 

// MARK: - Project Card
struct ProjectCard: View {
    let project: Project
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(
                String(
                        format: NSLocalizedString(L10n.projectId, comment: ""),
                        project.ProjId
                    )
)
                    .font(.caption.bold())
                    .foregroundColor(.IOMPrimary)
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "ellipsis")
                        .foregroundColor(.gray)
                }
            }
            
            Divider()
            
            VStack(spacing: 8) {
                InfoRow(label: L10n.projectName
                , value: project.ProjectName)
                InfoRow(label: L10n.projectManager, value: project.ProjectManagerName)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(
            Rectangle()
                .fill(Color.IOMPrimary)
                .frame(width: 6)
                .cornerRadius(3, corners: [.topLeft, .bottomLeft])
            , alignment: .leading
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
       
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack(alignment: .top) {
            Text(LocalizedStringKey( label))
                .font(.subheadline)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .font(.subheadline.bold())
                .foregroundColor(.primary)
                .multilineTextAlignment(.trailing)
        }
    }
}

struct ActionButton: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: {
          action()
        }) {
            HStack {
                Image(systemName: icon)
                Text(LocalizedStringKey(title))
                    .fontWeight(.semibold)
            }
            .font(.footnote)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(color)
            .cornerRadius(12)
        }
    }
}

// إضافة بسيطة لتحديد زوايا معينة للـ Rectangle
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape( RoundedCorner(radius: radius, corners: corners) )
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}




