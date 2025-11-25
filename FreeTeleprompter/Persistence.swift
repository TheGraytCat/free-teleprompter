import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    static var preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext

        // Add sample data for previews
        for i in 0..<5 {
            let newScript = NSManagedObject(entity: NSEntityDescription.entity(forEntityName: "Script", in: viewContext)!, insertInto: viewContext)
            newScript.setValue(UUID(), forKey: "id")
            newScript.setValue("Sample Script \(i + 1)", forKey: "name")
            newScript.setValue("This is sample script content for preview purposes.", forKey: "body")
            newScript.setValue(Date(), forKey: "createdAt")
            newScript.setValue(Date(), forKey: "updatedAt")
        }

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

        container.loadPersistentStores { description, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }

        container.viewContext.automaticallyMergesChangesFromParent = true
    }
}
