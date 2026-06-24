//
//  FinanceView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI
import CoreData

struct FinanceView: View {
    @ObservedObject var appData: AppState
    @Environment(\.managedObjectContext) var context
    @State private var showingAddAmount = false

    @FetchRequest(
        entity: Transactions.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \Transactions.date, ascending: false)]
    ) var transactions: FetchedResults<Transactions>

    var balance: Double {
        transactions.reduce(0) { total, entity in
            let amount = entity.amount
            return entity.type == "Income" ? total + amount : total - amount
        }
    }
    var income: Double {
        transactions.filter { $0.type == "Income" }.reduce(0) { $0 + $1.amount }
    }
    var expense: Double {
        transactions.filter { $0.type == "Expense" }.reduce(0) { $0 + $1.amount }
    }

    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                VStack(spacing: 16) {
                    balanceCard
                        .padding(.horizontal, AppTheme.screenPadding)
                        .padding(.top, 8)

                    List {
                        Section(header: Text("Recent Activity").foregroundColor(AppTheme.textSecondary)) {
                            ForEach(transactions) { entity in
                                TransactionRow(entity: entity)
                                    .listRowBackground(AppTheme.background)
                                    .listRowSeparator(.hidden)
                            }
                            .onDelete(perform: delete)
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
            .navigationBarTitle("Finance")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showingAddAmount = true } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(AppTheme.accentPurple)
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddAmount) {
                AddAmountView(appData: appData)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private var balanceCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Total Balance")
                .font(.subheadline)
                .foregroundColor(AppTheme.textSecondary)
            Text(String(format: "$%.2f", balance))
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(AppTheme.textPrimary)
            HStack(spacing: 24) {
                statPill(title: "Income", value: income,
                         color: AppTheme.accentGreen, icon: "arrow.down.circle.fill")
                statPill(title: "Expense", value: expense,
                         color: AppTheme.accentRed, icon: "arrow.up.circle.fill")
            }
            .padding(.top, 4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(AppTheme.card)
        .cornerRadius(AppTheme.cardCorner)
    }

    private func statPill(title: String, value: Double, color: Color, icon: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon).foregroundColor(color)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.caption2).foregroundColor(AppTheme.textSecondary)
                Text(String(format: "$%.2f", value)).font(.footnote.bold()).foregroundColor(AppTheme.textPrimary)
            }
        }
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets {
            context.delete(transactions[index])
        }
        PersistenceController.shared.save()
    }
}

struct TransactionRow: View {
    let entity: Transactions

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: entity.type == "Income" ? "arrow.down.left" : "arrow.up.right")
                .foregroundColor(.white)
                .frame(width: 36, height: 36)
                .background(entity.type == "Income" ? AppTheme.accentGreen : AppTheme.accentRed)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {
                Text(entity.title ?? "")
                    .foregroundColor(AppTheme.textPrimary)
                    .font(.system(size: 16, weight: .semibold))
                Text(entity.category ?? "")
                    .foregroundColor(AppTheme.textSecondary)
                    .font(.footnote)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text(String(format: "%@$%.2f", entity.type == "Income" ? "+" : "-", entity.amount))
                    .foregroundColor(entity.type == "Income" ? AppTheme.accentGreen : AppTheme.accentRed)
                    .font(.system(size: 15, weight: .bold))
                if let date = entity.date {
                    Text(date, style: .date)
                        .foregroundColor(AppTheme.textSecondary)
                        .font(.caption2)
                }
            }
        }
        .cardStyle()
    }
}

#Preview {
    FinanceView(appData: AppState())
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
