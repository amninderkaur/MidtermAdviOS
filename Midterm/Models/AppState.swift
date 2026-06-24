//
//  AppState.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI
import Combine

final class AppState: ObservableObject {
    @Published var userName: String {
        didSet { UserDefaults.standard.set(userName, forKey: "userName") }
    }
    @Published var userEmail: String {
        didSet { UserDefaults.standard.set(userEmail, forKey: "userEmail") }
    }
    @Published var notificationsEnabled: Bool {
        didSet { UserDefaults.standard.set(notificationsEnabled, forKey: "notificationsEnabled") }
    }
    @Published var darkModeEnabled: Bool {
        didSet { UserDefaults.standard.set(darkModeEnabled, forKey: "darkModeEnabled") }
    }

    init() {
        self.userName = UserDefaults.standard.string(forKey: "userName") ?? "Amy K"
        self.userEmail = UserDefaults.standard.string(forKey: "userEmail") ?? "amy@ex.com"
        self.notificationsEnabled = UserDefaults.standard.object(forKey: "notificationsEnabled") as? Bool ?? true
        self.darkModeEnabled = UserDefaults.standard.object(forKey: "darkModeEnabled") as? Bool ?? true
    }
}
