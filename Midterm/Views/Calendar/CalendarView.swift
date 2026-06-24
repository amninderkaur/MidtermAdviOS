//
//  CalendarView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI
import CoreData

struct CalendarView: View {
    @ObservedObject var appData: AppState
    @Environment(\.managedObjectContext) var context
    @State private var selectedDate: Date = .now
    @State private var showingAddEvent = false

    @FetchRequest(
        entity: Events.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \Events.date, ascending: true)]
    ) var eventEntities: FetchedResults<Events>

    private let calendar = Calendar.current

    private var eventsForSelectedDay: [Events] {
        eventEntities.filter {
            guard let date = $0.date else { return false }
            return calendar.isDate(date, inSameDayAs: selectedDate)
        }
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
                            ForEach(eventsForSelectedDay) { entity in
                                EventRow(entity: entity)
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

    private var weekDates: [Date] {
        let start = calendar.date(byAdding: .day, value: -3, to: .now) ?? .now
        return (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: start) }
    }

    private static let dayFormatter: DateFormatter = {
        let f = DateFormatter(); f.dateFormat = "EEE"; return f
    }()
    private static let numberFormatter: DateFormatter = {
        let f = DateFormatter(); f.dateFormat = "d"; return f
    }()

    private func delete(at offsets: IndexSet) {
        for index in offsets {
            context.delete(eventsForSelectedDay[index])
        }
        PersistenceController.shared.save()
    }
}

struct EventRow: View {
    let entity: Events

    var body: some View {
        HStack(spacing: 14) {
            Rectangle()
                .fill(EventTag(rawValue: entity.tag ?? "Work")?.color ?? AppTheme.accentBlue)
                .frame(width: 4)
                .cornerRadius(2)

            VStack(alignment: .leading, spacing: 4) {
                Text(entity.title ?? "")
                    .foregroundColor(AppTheme.textPrimary)
                    .font(.system(size: 16, weight: .semibold))
                Label(entity.location ?? "", systemImage: "mappin.and.ellipse")
                    .foregroundColor(AppTheme.textSecondary)
                    .font(.footnote)
            }

            Spacer()

            if let date = entity.date {
                Text(date, style: .time)
                    .foregroundColor(AppTheme.textSecondary)
                    .font(.caption)
            }
        }
        .cardStyle()
    }
}

#Preview {
    CalendarView(appData: AppState())
        .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
