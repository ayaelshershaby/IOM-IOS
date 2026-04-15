//
//  TaskFilterBar.swift
//  IOMiOS
//
//  Created by tmkn macpro on 08/02/2026.
//

import SwiftUI



struct TaskFilterBar: View {
    @Binding var selectedFilter: TaskFilter
    @Namespace private var animation

    var body: some View {
        HStack(spacing: 8) {
            ForEach(TaskFilter.allCases, id: \.self) { filter in
                Text(filter.rawValue)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(
                        selectedFilter == filter ? .white : .secondary
                    )
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background {
                        if selectedFilter == filter {
                            Capsule()
                                .fill(Color.IOMPrimary.gradient)
                                .matchedGeometryEffect(
                                    id: "FILTER",
                                    in: animation
                                )
                        }
                    }
                    .onTapGesture {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                            selectedFilter = filter
                        }
                    }
            }
        }
        .padding(6)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())

    }
}



