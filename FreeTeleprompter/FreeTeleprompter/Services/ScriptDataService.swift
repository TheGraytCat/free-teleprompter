//
//  ScriptDataService.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import CoreData
import Foundation

/// Service class for managing Script entity CRUD operations
class ScriptDataService {
    private let viewContext: NSManagedObjectContext

    init(viewContext: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.viewContext = viewContext
    }

    // MARK: - Fetch Operations

    /// Fetches all scripts ordered by most recently modified (updatedAt descending)
    func fetchAllScripts() throws -> [Script] {
        let fetchRequest: NSFetchRequest<Script> = Script.fetchRequest()
        fetchRequest.sortDescriptors = [NSSortDescriptor(keyPath: \Script.updatedAt, ascending: false)]

        do {
            return try viewContext.fetch(fetchRequest)
        } catch {
            throw ScriptDataError.fetchFailed(error)
        }
    }

    // MARK: - Create Operations

    /// Creates a new script with the given name and body
    /// - Parameters:
    ///   - name: The script name (required, non-empty)
    ///   - body: The script content (optional)
    /// - Returns: The newly created Script entity
    /// - Throws: ScriptDataError if validation fails or save fails
    func createScript(name: String, body: String?) throws -> Script {
        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw ScriptDataError.invalidName
        }

        let script = Script(context: viewContext)
        script.id = UUID()
        script.name = name
        script.body = body
        let now = Date()
        script.createdAt = now
        script.updatedAt = now

        do {
            try viewContext.save()
            return script
        } catch {
            viewContext.rollback()
            throw ScriptDataError.saveFailed(error)
        }
    }

    // MARK: - Update Operations

    /// Updates an existing script with new name and/or body
    /// - Parameters:
    ///   - script: The script to update
    ///   - name: The new name (required, non-empty)
    ///   - body: The new body content (optional)
    /// - Throws: ScriptDataError if validation fails or save fails
    func updateScript(_ script: Script, name: String, body: String?) throws {
        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            throw ScriptDataError.invalidName
        }

        script.name = name
        script.body = body
        script.updatedAt = Date()

        do {
            try viewContext.save()
        } catch {
            viewContext.rollback()
            throw ScriptDataError.saveFailed(error)
        }
    }

    // MARK: - Delete Operations

    /// Deletes a script from the persistent store
    /// - Parameter script: The script to delete
    /// - Throws: ScriptDataError if deletion fails
    func deleteScript(_ script: Script) throws {
        viewContext.delete(script)

        do {
            try viewContext.save()
        } catch {
            viewContext.rollback()
            throw ScriptDataError.deleteFailed(error)
        }
    }
}

// MARK: - Error Types

enum ScriptDataError: LocalizedError {
    case fetchFailed(Error)
    case saveFailed(Error)
    case deleteFailed(Error)
    case invalidName

    var errorDescription: String? {
        switch self {
        case .fetchFailed:
            return "Failed to load scripts. Please try again."
        case .saveFailed:
            return "Failed to save script. Please try again."
        case .deleteFailed:
            return "Failed to delete script. Please try again."
        case .invalidName:
            return "Script name cannot be empty."
        }
    }

    var recoverySuggestion: String? {
        switch self {
        case .fetchFailed, .saveFailed, .deleteFailed:
            return "If the problem persists, please restart the app."
        case .invalidName:
            return "Please enter a valid script name."
        }
    }
}
