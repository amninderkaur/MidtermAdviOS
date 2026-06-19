//
//  ToDoListView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

struct ToDoListView: View {
    @ObservedObject var appData: AppState
    @State private var showingAddReminder = false

    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                if appData.reminders.isEmpty {
                    emptyState
                } else {
                    List {
                        ForEach(appData.reminders) { reminder in
                            ReminderRow(reminder: reminder) {
                                toggle(reminder)
                            }
                            .listRowBackground(AppTheme.background)
                            .listRowSeparator(.hidden)
                        }
                        .onDelete(perform: delete)
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
            .navigationBarTitle("To-Do List")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showingAddReminder = true } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(AppTheme.accentPurple)
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddReminder) {
                AddReminderView(appData: appData)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "checklist")
                .font(.system(size: 48))
                .foregroundColor(AppTheme.textSecondary)
            Text("No reminders yet")
                .foregroundColor(AppTheme.textPrimary)
                .font(.headline)
            Text("Tap + to add your first reminder.")
                .foregroundColor(AppTheme.textSecondary)
                .font(.subheadline)
        }
    }

    private func toggle(_ reminder: Reminder) {
        if let index = appData.reminders.firstIndex(of: reminder) {
            appData.reminders[index].isDone.toggle()
        }
    }

    private func delete(at offsets: IndexSet) {
        appData.reminders.remove(atOffsets: offsets)
    }
}

struct ReminderRow: View {
    let reminder: Reminder
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Button(action: onToggle) {
                Image(systemName: reminder.isDone ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(reminder.isDone ? AppTheme.accentGreen : AppTheme.textSecondary)
                    .font(.title3)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 4) {
                Text(reminder.title)
                    .foregroundColor(AppTheme.textPrimary)
                    .strikethrough(reminder.isDone)
                    .font(.system(size: 16, weight: .semibold))
                Text(reminder.notes)
                    .foregroundColor(AppTheme.textSecondary)
                    .font(.footnote)
                Text(reminder.dueDate, style: .time)
                    .foregroundColor(AppTheme.textSecondary)
                    .font(.caption)
            }

            Spacer()

            Circle()
                .fill(reminder.priority.color)
                .frame(width: 10, height: 10)
        }
        .cardStyle()
    }
}

#Preview {
    ToDoListView(appData: AppState())
}
