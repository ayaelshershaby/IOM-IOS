//
//  FinanceFlowView.swift
//  IOMiOS
//
//  Created by tmkn macpro on 05/02/2026.
//

import SwiftUI

struct FinanceFlowView: View {
  
    var body: some View {
        NavigationStack {
            FinanceView()
        }
    }
}

#Preview {
    FinanceFlowView()
}


struct FinanceView: View {
    var body: some View {
        List {
            NavigationLink {
                FinanceTransactionsView()
            } label: {
                Label("Transactions", systemImage: "list.bullet.rectangle")
            }
            NavigationLink {
                FinanceReportsView()
            } label: {
                Label("Reports", systemImage: "chart.pie.fill")
            }
        }
        .navigationTitle(LocalizedStringKey(L10n.finance))
    }
}

struct FinanceTransactionsView: View {
    var body: some View {
        Text("Transactions List")
            .navigationTitle("Transactions")
    }
}

struct FinanceReportsView: View {
    var body: some View {
        Text("Finance Reports")
            .navigationTitle("Reports")
    }
}

