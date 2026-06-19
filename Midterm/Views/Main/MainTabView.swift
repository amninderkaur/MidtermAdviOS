//
//  MainTabView.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

struct MainTabView: View {
      @ObservedObject var appData: AppState
      let onLogOut: () -> Void
      @State private var selectedTab = 0

      var body: some View {
          TabView(selection: $selectedTab) {
              ToDoListView(appData: appData)
                  .tabItem { Label("To-Do", systemImage: "checklist") }
                  .tag(0)

              CalendarView(appData: appData)
                  .tabItem { Label("Calendar", systemImage: "calendar") }
                  .tag(1)

              FinanceView(appData: appData)
                  .tabItem { Label("Finance", systemImage: "dollarsign.circle") }
                  .tag(2)

              SettingsView(appData: appData, onLogOut: onLogOut)
                  .tabItem { Label("Settings", systemImage: "gearshape") }
                  .tag(3)
          }
          .tint(AppTheme.accentPurple)
      }
  }


#Preview {
    MainTabView(appData: AppState(), onLogOut: {})
    }

