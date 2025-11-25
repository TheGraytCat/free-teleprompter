//
//  EditScriptView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI
import CoreData

/// Reusable view for creating new scripts or editing existing ones
/// Supports both create mode (script = nil) and edit mode (script provided)
struct EditScriptView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.managedObjectContext) private var viewContext

    let script: Script?

    @State private var scriptName: String = ""
    @State private var scriptBody: String = ""
    @State private var showingSaveError = false
    @State private var errorMessage: String = ""

    private let scriptDataService: ScriptDataService

    init(script: Script? = nil) {
        self.script = script
        self.scriptDataService = ScriptDataService()
    }

    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Script Name", text: $scriptName)
                }

                Section {
                    ZStack(alignment: .topLeading) {
                        // TextEditor background
                        if scriptBody.isEmpty {
                            Text("Enter your script...")
                                .foregroundColor(.secondary.opacity(0.5))
                                .padding(.top, 8)
                                .padding(.leading, 4)
                        }

                        TextEditor(text: $scriptBody)
                            .frame(minHeight: 200)
                    }
                }
            }
            .navigationTitle(script == nil ? "New Script" : "Edit Script")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveScript()
                    }
                    .disabled(scriptName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .alert("Error", isPresented: $showingSaveError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage)
            }
            .onAppear {
                loadScriptData()
            }
        }
    }

    // MARK: - Private Methods

    /// Loads existing script data when in edit mode
    private func loadScriptData() {
        guard let script = script else { return }
        scriptName = script.name ?? ""
        scriptBody = script.body ?? ""
    }

    /// Saves the script (creates new or updates existing)
    private func saveScript() {
        do {
            if let existingScript = script {
                // Edit mode: update existing script
                try scriptDataService.updateScript(
                    existingScript,
                    name: scriptName,
                    body: scriptBody.isEmpty ? nil : scriptBody
                )
            } else {
                // Create mode: create new script
                _ = try scriptDataService.createScript(
                    name: scriptName,
                    body: scriptBody.isEmpty ? nil : scriptBody
                )
            }
            dismiss()
        } catch let error as ScriptDataError {
            errorMessage = error.localizedDescription
            showingSaveError = true
        } catch {
            errorMessage = "An unexpected error occurred. Please try again."
            showingSaveError = true
        }
    }
}

#Preview("Create Mode") {
    EditScriptView(script: nil)
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}

#Preview("Edit Mode") {
    let context = PersistenceController.preview.container.viewContext
    let sampleScript = Script(context: context)
    sampleScript.id = UUID()
    sampleScript.name = "Sample Script"
    sampleScript.body = "This is a sample script for preview purposes."
    sampleScript.createdAt = Date()
    sampleScript.updatedAt = Date()

    return EditScriptView(script: sampleScript)
        .environment(\.managedObjectContext, context)
}
