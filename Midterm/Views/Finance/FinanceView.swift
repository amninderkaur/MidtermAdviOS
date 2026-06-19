//
//  FinanceView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

struct FinanceView: View {
      @ObservedObject var appData: AppState
      @State private var showingAddAmount = false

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
                              ForEach(appData.transactions) { transaction in
                                  TransactionRow(transaction: transaction)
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
              Text(String(format: "$%.2f", appData.balance))
                  .font(.system(size: 34, weight: .bold))
                  .foregroundColor(AppTheme.textPrimary)

              HStack(spacing: 24) {
                  statPill(title: "Income", value: income, color: AppTheme.accentGreen, icon: "arrow.down.circle.fill")
                  statPill(title: "Expense", value: expense, color: AppTheme.accentRed, icon: "arrow.up.circle.fill")
              }
              .padding(.top, 4)
          }
          .frame(maxWidth: .infinity, alignment: .leading)
          .padding(20)
          .background(AppTheme.card)
          .cornerRadius(AppTheme.cardCorner)
      }

      private var income: Double {
          appData.transactions.filter { $0.type == .income }.reduce(0) { $0 + $1.amount }
      }
      private var expense: Double {
          appData.transactions.filter { $0.type == .expense }.reduce(0) { $0 + $1.amount }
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
          appData.transactions.remove(atOffsets: offsets)
      }
  }

  struct TransactionRow: View {
      let transaction: Transaction

      var body: some View {
          HStack(spacing: 14) {
              Image(systemName: transaction.type == .income ? "arrow.down.left" : "arrow.up.right")
                  .foregroundColor(.white)
                  .frame(width: 36, height: 36)
                  .background(transaction.type == .income ? AppTheme.accentGreen : AppTheme.accentRed)
                  .clipShape(Circle())

              VStack(alignment: .leading, spacing: 4) {
                  Text(transaction.title)
                      .foregroundColor(AppTheme.textPrimary)
                      .font(.system(size: 16, weight: .semibold))
                  Text(transaction.category)
                      .foregroundColor(AppTheme.textSecondary)
                      .font(.footnote)
              }

              Spacer()

              VStack(alignment: .trailing, spacing: 4) {
                  Text(String(format: "%@$%.2f", transaction.type == .income ? "+" : "-", transaction.amount))
                      .foregroundColor(transaction.type == .income ? AppTheme.accentGreen : AppTheme.accentRed)
                      .font(.system(size: 15, weight: .bold))
                  Text(transaction.date, style: .date)
                      .foregroundColor(AppTheme.textSecondary)
                      .font(.caption2)
              }
          }
          .cardStyle()
      }
  }

  #Preview {
      FinanceView(appData: AppState())
  }
 
