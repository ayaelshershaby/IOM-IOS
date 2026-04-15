//
//  SalesFlowView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI



struct SalesFlowView: View {

    var body: some View {
        NavigationStack {
            SalesView()
        }
    }
}

#Preview {
    SalesFlowView()
}


struct SalesView: View {
    var body: some View {
        List {
            NavigationLink {
                SalesOrdersView()
            } label: {
                Label("Orders", systemImage: "cart.fill")
            }

            NavigationLink {
                SalesAnalyticsView()
            } label: {
                Label("Analytics", systemImage: "chart.line.uptrend.xyaxis")
            }
        }
        .navigationTitle(LocalizedStringKey(L10n.sales))
    }
}


struct SalesOrdersView: View {
    var body: some View {
        Text("Orders List")
            .navigationTitle("Orders")
    }
}

struct SalesAnalyticsView: View {
    var body: some View {
        Text("Sales Analytics")
            .navigationTitle("Analytics")
    }
}
