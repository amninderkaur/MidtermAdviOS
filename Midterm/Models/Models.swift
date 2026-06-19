//
//  Models.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

enum Priority: String, CaseIterable, Identifiable {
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

  struct Reminder: Identifiable, Equatable {
      let id = UUID()
      var title: String
      var notes: String
      var dueDate: Date
      var priority: Priority
      var isDone: Bool = false
  }

  // MARK: - Calendar

  enum EventTag: String, CaseIterable, Identifiable {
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

  struct CalendarEvent: Identifiable, Equatable {
      let id = UUID()
      var title: String
      var location: String
      var date: Date
      var tag: EventTag
  }

  // MARK: - Finance

  enum TransactionType: String, CaseIterable, Identifiable {
      case income = "Income", expense = "Expense"
      var id: String { rawValue }
  }

  struct Transaction: Identifiable, Equatable {
      let id = UUID()
      var title: String
      var category: String
      var amount: Double
      var date: Date
      var type: TransactionType
      var signedAmount: Double { type == .income ? amount : -amount }
  }
 
