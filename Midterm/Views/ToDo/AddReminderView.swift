//
//  AddReminderView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

struct AddReminderView: View {
      @Environment(\.presentationMode) var presentationMode
      @ObservedObject var appData: AppState

      @State private var title: String = ""
      @State private var notes: String = ""
      @State private var dueDate: Date = .now
      @State private var priority: Priority = .medium

      private var isValid: Bool { !title.trimmingCharacters(in: .whitespaces).isEmpty }

      var body: some View {
          NavigationView {
              Form {
                  Section(header: Text("Details")) {
                      TextField("Title", text: $title)
                      TextField("Notes", text: $notes)
                  }

                  Section(header: Text("Schedule")) {
                      DatePicker("Due", selection: $dueDate)
                  }

                  Section(header: Text("Priority")) {
                      Picker("Priority", selection: $priority) {
                          ForEach(Priority.allCases) { level in
                              Text(level.rawValue).tag(level)
                          }
                      }
                      .pickerStyle(SegmentedPickerStyle())
                  }
              }
              .navigationBarTitle("New Reminder", displayMode: .inline)
              .toolbar {
                  ToolbarItem(placement: .cancellationAction) {
                      Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                  }
                  ToolbarItem(placement: .confirmationAction) {
                      Button("Save") {
                          saveReminder()
                      }
                      .disabled(!isValid)
                  }
              }
          }
          .navigationViewStyle(StackNavigationViewStyle())
      }

      private func saveReminder() {
          let reminder = Reminder(title: title, notes: notes, dueDate: dueDate, priority: priority)
          appData.addReminder(reminder)
          presentationMode.wrappedValue.dismiss()
      }
  }

  #Preview {
      AddReminderView(appData: AppState())
  }
