//
//  MidtermApp.swift
//  Midterm
//
//  Created by Amninder Kaur on 2026-06-19.
//

import SwiftUI

@main
struct MidtermApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}

