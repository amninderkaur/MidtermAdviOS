//
//  Models.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//
import SwiftUI

// MARK: - To-Do

enum Priority: String, CaseIterable, Identifiable, Codable {
    case low = "Low", medium = "Medium", high = "High"
    var id: String { rawValue }
    var color: Color {
        switch self {
        case .low: return AppTheme.accentGreen
        case .medium: return AppTheme.accentOrange
        case .high: return AppTheme.accentRed
        }
    }
}

struct Reminder: Identifiable, Equatable, Codable {
    let id: UUID
    var title: String
    var notes: String
    var dueDate: Date
    var priority: Priority
    var isDone: Bool

    init(id: UUID = UUID(), title: String, notes: String,
         dueDate: Date, priority: Priority, isDone: Bool = false) {
        self.id = id
        self.title = title
        self.notes = notes
        self.dueDate = dueDate
        self.priority = priority
        self.isDone = isDone
    }
}

// MARK: - Calendar

enum EventTag: String, CaseIterable, Identifiable, Codable {
    case work = "Work", personal = "Personal", health = "Health", social = "Social"
    var id: String { rawValue }
    var color: Color {
        switch self {
        case .work: return AppTheme.accentBlue
        case .personal: return AppTheme.accentOrange
        case .health: return AppTheme.accentRed
        case .social: return AppTheme.accentGreen
        }
    }
}

struct CalendarEvent: Identifiable, Equatable, Codable {
    let id: UUID
    var title: String
    var location: String
    var date: Date
    var tag: EventTag

    init(id: UUID = UUID(), title: String, location: String, date: Date, tag: EventTag) {
        self.id = id
        self.title = title
        self.location = location
        self.date = date
        self.tag = tag
    }
}

// MARK: - Finance

enum TransactionType: String, CaseIterable, Identifiable, Codable {
    case income = "Income", expense = "Expense"
    var id: String { rawValue }
}

struct Transaction: Identifiable, Equatable, Codable {
    let id: UUID
    var title: String
    var category: String
    var amount: Double
    var date: Date
    var type: TransactionType
    var signedAmount: Double { type == .income ? amount : -amount }

    init(id: UUID = UUID(), title: String, category: String,
         amount: Double, date: Date, type: TransactionType) {
        self.id = id
        self.title = title
        self.category = category
        self.amount = amount
        self.date = date
        self.type = type
    }
}
