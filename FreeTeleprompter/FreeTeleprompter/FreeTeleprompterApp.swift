//
//  FreeTeleprompterApp.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI

@main
struct FreeTeleprompterApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ScriptListView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
