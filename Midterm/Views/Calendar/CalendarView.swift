//
//  CalendarView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

struct CalendarView: View {
    @ObservedObject var appData: AppState
    @State private var selectedDate: Date = .now
    @State private var showingAddEvent = false

    private let calendar = Calendar.current

    private var weekDates: [Date] {
        let start = calendar.date(byAdding: .day, value: -3, to: .now) ?? .now
        return (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: start) }
    }

    private var eventsForSelectedDay: [CalendarEvent] {
        appData.events
            .filter { calendar.isDate($0.date, inSameDayAs: selectedDate) }
            .sorted { $0.date < $1.date }
    }

    var body: some View {
        NavigationView {
            ZStack {
                AppTheme.background.ignoresSafeArea()

                VStack(spacing: 0) {
                    weekStrip

                    if eventsForSelectedDay.isEmpty {
                        Spacer()
                        VStack(spacing: 8) {
                            Image(systemName: "calendar.badge.exclamationmark")
                                .font(.system(size: 40))
                                .foregroundColor(AppTheme.textSecondary)
                            Text("No events on this day")
                                .foregroundColor(AppTheme.textSecondary)
                        }
                        Spacer()
                    } else {
                        List {
                            ForEach(eventsForSelectedDay) { event in
                                EventRow(event: event)
                                    .listRowBackground(AppTheme.background)
                                    .listRowSeparator(.hidden)
                            }
                            .onDelete(perform: delete)
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .navigationBarTitle("Calendar")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showingAddEvent = true } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(AppTheme.accentPurple)
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddEvent) {
                AddEventView(appData: appData, initialDate: selectedDate)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }

    private var weekStrip: some View {
        HStack(spacing: 10) {
            ForEach(weekDates, id: \.self) { date in
                let isSelected = calendar.isDate(date, inSameDayAs: selectedDate)
                VStack(spacing: 6) {
                    Text(date, formatter: Self.dayFormatter)
                        .font(.caption2)
                        .foregroundColor(isSelected ? .white : AppTheme.textSecondary)
                    Text(date, formatter: Self.numberFormatter)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(isSelected ? .white : AppTheme.textPrimary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(isSelected ? AppTheme.accentPurple : AppTheme.card)
                .cornerRadius(12)
                .onTapGesture { selectedDate = date }
            }
        }
        .padding(.horizontal, AppTheme.screenPadding)
        .padding(.vertical, 12)
    }

    private static let dayFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "EEE"
        return f
    }()
    private static let numberFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "d"
        return f
    }()

    private func delete(at offsets: IndexSet) {
        let idsToDelete = offsets.map { eventsForSelectedDay[$0].id }
        appData.events.removeAll { idsToDelete.contains($0.id) }
    }
}

struct EventRow: View {
    let event: CalendarEvent

    var body: some View {
        HStack(spacing: 14) {
            Rectangle()
                .fill(event.tag.color)
                .frame(width: 4)
                .cornerRadius(2)

            VStack(alignment: .leading, spacing: 4) {
                Text(event.title)
                    .foregroundColor(AppTheme.textPrimary)
                    .font(.system(size: 16, weight: .semibold))
                Label(event.location, systemImage: "mappin.and.ellipse")
                    .foregroundColor(AppTheme.textSecondary)
                    .font(.footnote)
            }

            Spacer()

            Text(event.date, style: .time)
                .foregroundColor(AppTheme.textSecondary)
                .font(.caption)
        }
        .cardStyle()
    }
}

#Preview {
    CalendarView(appData: AppState())
}
