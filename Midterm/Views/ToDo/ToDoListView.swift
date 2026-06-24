//
//  ToDoListView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI
import CoreData

struct ToDoListView: View {
    @ObservedObject var appData: AppState
    @Environment(\.managedObjectContext) var context

    @FetchRequest(
        entity: Reminders.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \Reminders.dueDate, ascending: true)]
    ) var reminderEntities: FetchedResults<Reminders>

    @State private var showingAddReminder = false

    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                if reminderEntities.isEmpty {
                    emptyState
                } else {
                    List {
                        ForEach(reminderEntities) { entity in
                            ReminderRow(entity: entity) {
                                toggleDone(entity)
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

    private func toggleDone(_ entity: Reminders) {
        entity.isDone.toggle()
        PersistenceController.shared.save()
    }

    private func delete(at offsets: IndexSet) {
        for index in offsets {
            context.delete(reminderEntities[index])
        }
        PersistenceController.shared.save()
    }
}

// Row now reads from ReminderEntity (the Core Data object)
// instead of the plain Reminder struct.
struct ReminderRow: View {
    let entity: Reminders
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 14) {
            Button(action: onToggle) {
                Image(systemName: entity.isDone ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(entity.isDone ? AppTheme.accentGreen : AppTheme.textSecondary)
                    .font(.title3)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 4) {
                Text(entity.title ?? "")
                    .foregroundColor(AppTheme.textPrimary)
                    .strikethrough(entity.isDone)
                    .font(.system(size: 16, weight: .semibold))
                Text(entity.notes ?? "")
                    .foregroundColor(AppTheme.textSecondary)
                    .font(.footnote)
                if let date = entity.dueDate {
                    Text(date, style: .time)
                        .foregroundColor(AppTheme.textSecondary)
                        .font(.caption)
                }
            }

            Spacer()

            Circle()
                .fill(Priority(rawValue: entity.priority ?? "Medium")?.color ?? AppTheme.accentOrange)
                .frame(width: 10, height: 10)
        }
        .cardStyle()
    }
}

#Preview {
    ToDoListView(appData: AppState())
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
