//
//  SettingsView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI
import CoreData

struct SettingsView: View {
    @ObservedObject var appData: AppState
    let onLogOut: () -> Void
    @State private var showingLogOutAlert = false

    @FetchRequest(entity: Reminders.entity(), sortDescriptors: [])
    var reminderEntities: FetchedResults<Reminders>

    @FetchRequest(entity: Events.entity(), sortDescriptors: [])
    var eventEntities: FetchedResults<Events>

    @FetchRequest(entity: Transactions.entity(), sortDescriptors: [])
    var transactionEntities: FetchedResults<Transactions>

    var body: some View {
        NavigationView {
            List {
                Section {
                    HStack(spacing: 16) {
                        Circle()
                            .fill(AppTheme.accentPurple)
                            .frame(width: 56, height: 56)
                            .overlay(
                                Text(initials)
                                    .font(.headline)
                                    .foregroundColor(.white)
                            )
                        VStack(alignment: .leading, spacing: 4) {
                            Text(appData.userName)
                                .font(.headline)
                                .foregroundColor(AppTheme.textPrimary)
                            Text(appData.userEmail)
                                .font(.footnote)
                                .foregroundColor(AppTheme.textSecondary)
                        }
                    }
                    .padding(.vertical, 6)
                    .listRowBackground(AppTheme.card)
                }

                Section(header: Text("Preferences")) {
                    Toggle("Notifications", isOn: $appData.notificationsEnabled)
                    Toggle("Dark Mode", isOn: $appData.darkModeEnabled)
                }
                .listRowBackground(AppTheme.card)

                Section(header: Text("Summary")) {
                    HStack {
                        Text("Reminders")
                        Spacer()
                        Text("\(reminderEntities.count)").foregroundColor(AppTheme.textSecondary)
                    }
                    HStack {
                        Text("Events")
                        Spacer()
                        Text("\(eventEntities.count)").foregroundColor(AppTheme.textSecondary)
                    }
                    HStack {
                        Text("Transactions")
                        Spacer()
                        Text("\(transactionEntities.count)").foregroundColor(AppTheme.textSecondary)
                    }
                }
                .listRowBackground(AppTheme.card)

                Section {
                    Button(action: { showingLogOutAlert = true }) {
                        Text("Log Out")
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    .listRowBackground(AppTheme.card)
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(AppTheme.background)
            .navigationBarTitle("Settings")
            .alert("Log out of your account?", isPresented: $showingLogOutAlert) {
                Button("Log Out", role: .destructive) { onLogOut() }
                Button("Cancel", role: .cancel) {}
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private var initials: String {
        let parts = appData.userName.split(separator: " ")
        return parts.compactMap { $0.first }.map(String.init).joined()
    }
}

#Preview {
    SettingsView(appData: AppState(), onLogOut: {})
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
