//
//  AddEventView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

struct AddEventView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var appData: AppState
    let initialDate: Date

    @State private var title: String = ""
    @State private var location: String = ""
    @State private var date: Date
    @State private var tag: EventTag = .work

    init(appData: AppState, initialDate: Date) {
        self.appData = appData
        self.initialDate = initialDate
        _date = State(initialValue: initialDate)
    }

    private var isValid: Bool { !title.trimmingCharacters(in: .whitespaces).isEmpty }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Details")) {
                    TextField("Event title", text: $title)
                    TextField("Location", text: $location)
                }

                Section(header: Text("When")) {
                    DatePicker("Date & time", selection: $date)
                }

                Section(header: Text("Tag")) {
                    Picker("Tag", selection: $tag) {
                        ForEach(EventTag.allCases) { t in
                            Text(t.rawValue).tag(t)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
            }
            .navigationBarTitle("New Event", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { presentationMode.wrappedValue.dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { saveEvent() }
                        .disabled(!isValid)
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private func saveEvent() {
        let event = CalendarEvent(title: title, location: location, date: date, tag: tag)
        appData.addEvent(event)
        presentationMode.wrappedValue.dismiss()
    }
}

#Preview {
    AddEventView(appData: AppState(), initialDate: .now)
}
