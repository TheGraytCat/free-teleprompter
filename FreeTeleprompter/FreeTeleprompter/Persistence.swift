//
//  Persistence.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    static var preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext

        // Add preview data for SwiftUI previews
        let sampleScript1 = Script(context: viewContext)
        sampleScript1.id = UUID()
        sampleScript1.name = "Product Demo"
        sampleScript1.body = "Welcome to our amazing product. Today I'll show you how it works and why it's the best solution for your needs."
        sampleScript1.createdAt = Date().addingTimeInterval(-86400) // 1 day ago
        sampleScript1.updatedAt = Date().addingTimeInterval(-3600) // 1 hour ago

        let sampleScript2 = Script(context: viewContext)
        sampleScript2.id = UUID()
        sampleScript2.name = "Morning Greeting"
        sampleScript2.body = "Good morning everyone! Today is going to be an incredible day."
        sampleScript2.createdAt = Date().addingTimeInterval(-172800) // 2 days ago
        sampleScript2.updatedAt = Date().addingTimeInterval(-172800)

        do {
            try viewContext.save()
        } catch {
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
        return result
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "FreeTeleprompter")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
