//
//  HomeView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//
import SwiftUI


struct HomeView: View {

    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    @EnvironmentObject var router: AppRouter

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // MARK: - 🔹WorkFlows Section
                assignedWorkflowCard
                    .padding(.top)

                // MARK: - 🔹Business Units Title
                Text(LocalizedStringKey(L10n.bussinessUnits))
                    .font(.system(.title3, design: .rounded))
                    .bold()
                    .padding(.horizontal)

                // MARK: - 🔹 Grid
                LazyVGrid(columns: columns, spacing: 16) {
                    
//                    NavigationLink(value: AppRoute.) {
//                        CategoryCard(
//                            title: L10n.projectManagement,
//                            icon: "square.stack.3d.up.fill"
//                        )
//                    }

                    Button {
//                        router.homePath.append(.projects)
                        router.flow = .projectManagement
                    } label: {
                        CategoryCard(
                            title: L10n.projectManagement,
                            icon: "square.stack.3d.up.fill"
                        )
                    }
                    .buttonStyle(.plain)

                    Button {
//                        router.push(.finance)
//                        router.flow = .finance
                    } label: {
                        CategoryCard(
                            title: L10n.finance,
                            icon: "dollarsign.circle.fill"
                        )
                    }
                    .buttonStyle(.plain)

                    Button {
//                        router.push(.sales)
//                        appRouter.flow = .sales
                    } label: {
                        CategoryCard(
                            title: L10n.sales,
                            icon: "chart.line.uptrend.xyaxis"
                        )
                    }
                    .buttonStyle(.plain)

                    Button {
//                        appRouter.flow = .purchasing
//                        router.push(.purchasing)
                    } label: {
                        CategoryCard(
                            title: L10n.purchasing,
                            icon: "cart.fill"
                        )
                    }
                    .buttonStyle(.plain)
                }
                .padding(.horizontal)
            }
        }
        .navigationTitle(LocalizedStringKey(L10n.home))
//        .toolbar {
//            ToolbarItem(placement: .topBarTrailing) {
//                Button {
//                    router.push(.profile)
//                } label: {
//                    Image(systemName: "person.crop.circle.fill")
//                        .font(.title3)
//                }
//            }
//        }
    }
}





#Preview {
    HomeView()
}


// MARK: - 🔹WorkFlows Assigned to Me
private extension HomeView {
    var assignedWorkflowCard: some View {
            HStack(spacing: 16) {
                
                Image(systemName: "person.crop.rectangle.stack")
                    .font(.system(size: 28))
                    .foregroundStyle(.teal)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(LocalizedStringKey(L10n.myWorkflow))
                        .font(.headline)
                        .textCase(.uppercase)
                    
                    Text(LocalizedStringKey(L10n.workflowAttention))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(
                LinearGradient(
                    colors: [.IOMPrimary.opacity(0.15), .clear],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 20))
            

        .padding(.horizontal)
    }
}



// MARK: - 🔹Category Card
struct CategoryCard: View {
    let title: String
    let icon: String
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 28)
                .fill(Color.IOMPrimary)

            backgroundDecor
            
            VStack(alignment: .leading, spacing: 0) {
                
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.15))
                        .frame(width: 52, height: 52)
                    
                    Image(systemName: icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 26, height: 26)
                        .foregroundColor(.white)
                }
                .padding(.top, 20)
                
                Spacer()
                VStack(alignment: .leading, spacing: 6) {
                    Text(LocalizedStringKey(title))
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                    
                    Capsule()
                        .fill(Color.white.opacity(0.5))
                        .frame(width: 28, height: 3.5)
                }
                .padding(.bottom, 20)
            }
            .padding(.horizontal, 20)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 170) // الارتفاع المطلوب
        .shadow(color: Color.black.opacity(0.12), radius: 10, x: 0, y: 8)
    }
    
    // زخرفة خلفية بسيطة تشبه الصورة الأصلية
    private var backgroundDecor: some View {
        GeometryReader { geo in
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.06))
                    .frame(width: geo.size.width * 0.8)
                    .offset(x: geo.size.width * 0.3, y: geo.size.height * 0.2)
                
                Circle()
                    .fill(Color.white.opacity(0.04))
                    .frame(width: geo.size.width * 0.6)
                    .offset(x: geo.size.width * 0.5, y: geo.size.height * 0.5)
            }
        }
        .clipped()
    }
}
