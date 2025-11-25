import CoreData
import Foundation

/// Service class for managing Script entities in Core Data
class ScriptDataService {
    private let viewContext: NSManagedObjectContext

    /// Initialize with a managed object context
    /// - Parameter context: The NSManagedObjectContext to use for operations
    init(context: NSManagedObjectContext) {
        self.viewContext = context
    }

    /// Fetches all scripts ordered by most recently updated
    /// - Returns: Array of Script objects sorted by updatedAt descending
    /// - Throws: Core Data fetch errors
    func fetchAllScripts() throws -> [Script] {
        let request = NSFetchRequest<Script>(entityName: "Script")
        request.sortDescriptors = [NSSortDescriptor(key: "updatedAt", ascending: false)]

        return try viewContext.fetch(request)
    }

    /// Creates a new script with the given name and body
    /// - Parameters:
    ///   - name: The name of the script (required)
    ///   - body: The body content of the script (optional)
    /// - Returns: The newly created Script object
    /// - Throws: Core Data save errors
    func createScript(name: String, body: String?) throws -> Script {
        guard !name.isEmpty else {
            throw ScriptDataError.emptyName
        }

        let script = Script(context: viewContext)
        script.id = UUID()
        script.name = name
        script.body = body
        script.createdAt = Date()
        script.updatedAt = Date()

        try saveContext()

        return script
    }

    /// Updates an existing script with new name and/or body
    /// - Parameters:
    ///   - script: The script to update
    ///   - name: The new name for the script (required)
    ///   - body: The new body content (optional)
    /// - Throws: Core Data save errors or validation errors
    func updateScript(_ script: Script, name: String, body: String?) throws {
        guard !name.isEmpty else {
            throw ScriptDataError.emptyName
        }

        script.name = name
        script.body = body
        script.updatedAt = Date()

        try saveContext()
    }

    /// Deletes a script from the persistent store
    /// - Parameter script: The script to delete
    /// - Throws: Core Data save errors
    func deleteScript(_ script: Script) throws {
        viewContext.delete(script)
        try saveContext()
    }

    // MARK: - Private Helpers

    private func saveContext() throws {
        guard viewContext.hasChanges else { return }

        do {
            try viewContext.save()
        } catch {
            viewContext.rollback()
            throw ScriptDataError.saveFailed(underlyingError: error)
        }
    }
}

// MARK: - Error Types

enum ScriptDataError: LocalizedError {
    case emptyName
    case saveFailed(underlyingError: Error)

    var errorDescription: String? {
        switch self {
        case .emptyName:
            return "Script name cannot be empty"
        case .saveFailed(let error):
            return "Failed to save script: \(error.localizedDescription)"
        }
    }
}
