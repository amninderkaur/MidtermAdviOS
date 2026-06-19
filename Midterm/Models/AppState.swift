//
//  AppState.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI
  import Combine

  final class AppState: ObservableObject {
      @Published var userName: String = "Amninder kaur"
      @Published var userEmail: String = "example@ex.com"
      @Published var notificationsEnabled: Bool = true
      @Published var darkModeEnabled: Bool = true

      @Published var reminders: [Reminder] = [
          Reminder(title: "Submit project proposal", notes: "Send to manager for review", dueDate: .now.addingTimeInterval(3600), priority: .high),
          Reminder(title: "Buy groceries", notes: "Milk, eggs, bread", dueDate: .now.addingTimeInterval(7200), priority: .low),
          Reminder(title: "Call dentist", notes: "Reschedule appointment", dueDate: .now.addingTimeInterval(86400), priority: .medium)
      ]

      @Published var events: [CalendarEvent] = [
          CalendarEvent(title: "Team standup", location: "Zoom", date: .now.addingTimeInterval(1800), tag: .work),
          CalendarEvent(title: "Gym session", location: "Downtown Fitness", date: .now.addingTimeInterval(5400), tag: .health),
          CalendarEvent(title: "Dinner with Sam", location: "The Bistro", date: .now.addingTimeInterval(90000), tag: .social)
      ]

      @Published var transactions: [Transaction] = [
          Transaction(title: "Paycheck", category: "Salary", amount: 2400, date: .now.addingTimeInterval(-86400), type: .income),
          Transaction(title: "Groceries", category: "Food", amount: 64.20, date: .now.addingTimeInterval(-43200), type: .expense),
          Transaction(title: "Netflix", category: "Subscription", amount: 15.99, date: .now.addingTimeInterval(-3600), type: .expense)
      ]

      var balance: Double {
          transactions.reduce(0) { $0 + $1.signedAmount }
      }

      func addReminder(_ reminder: Reminder) {
          reminders.insert(reminder, at: 0)
      }

      func addEvent(_ event: CalendarEvent) {
          events.append(event)
          events.sort { $0.date < $1.date }
      }

      func addTransaction(_ transaction: Transaction) {
          transactions.insert(transaction, at: 0)
      }
  }
 
