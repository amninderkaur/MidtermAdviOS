//
//  AddAmountView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI
import CoreData

struct AddAmountView: View {
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.managedObjectContext) var context
    @ObservedObject var appData: AppState

    @State private var title: String = ""
    @State private var category: String = ""
    @State private var amountText: String = ""
    @State private var date: Date = .now
    @State private var type: TransactionType = .expense

    private var amountValue: Double? { Double(amountText) }
    private var isValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty && (amountValue ?? 0) > 0
    }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Type")) {
                    Picker("Type", selection: $type) {
                        ForEach(TransactionType.allCases) { t in
                            Text(t.rawValue).tag(t)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                Section(header: Text("Details")) {
                    TextField("Title (e.g. Groceries)", text: $title)
                    TextField("Category", text: $category)
                    TextField("Amount", text: $amountText)
                        .keyboardType(.decimalPad)
                }
                Section(header: Text("Date")) {
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                }
            }
            .navigationBarTitle("New Amount", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { saveTransaction() }
                        .disabled(!isValid)
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private func saveTransaction() {
        let newTransaction = Transactions(context: context)
        newTransaction.id = UUID()
        newTransaction.title = title
        newTransaction.category = category.isEmpty ? type.rawValue : category
        newTransaction.amount = amountValue ?? 0
        newTransaction.date = date
        newTransaction.type = type.rawValue
        PersistenceController.shared.save()
        presentationMode.wrappedValue.dismiss()
    }
}

#Preview {
    AddAmountView(appData: AppState())
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
