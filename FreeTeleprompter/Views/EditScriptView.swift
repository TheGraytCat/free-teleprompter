import SwiftUI
import CoreData

/// A view for creating new scripts or editing existing ones
/// Accepts an optional Script parameter - nil for create mode, non-nil for edit mode
struct EditScriptView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.managedObjectContext) private var viewContext

    let script: Script?

    @State private var scriptName: String = ""
    @State private var scriptBody: String = ""
    @State private var showingErrorAlert = false
    @State private var errorMessage: String = ""
    @State private var showRetryOption = false

    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Script Name", text: $scriptName)
                        .accessibilityLabel("Script Name")
                        .accessibilityHint("Enter a name for your script")
                }

                Section {
                    TextEditor(text: $scriptBody)
                        .frame(minHeight: 200)
                        .overlay(alignment: .topLeading) {
                            if scriptBody.isEmpty {
                                Text("Enter your script...")
                                    .foregroundStyle(.secondary)
                                    .padding(.top, 8)
                                    .padding(.leading, 4)
                                    .allowsHitTesting(false)
                            }
                        }
                        .accessibilityLabel("Script Body")
                        .accessibilityHint("Enter the content of your script")
                }
            }
            .navigationTitle(script == nil ? "New Script" : "Edit Script")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveScript()
                    }
                    .disabled(scriptName.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .alert("Error", isPresented: $showingErrorAlert) {
                Button("OK", role: .cancel) {
                    showingErrorAlert = false
                }

                if showRetryOption {
                    Button("Retry") {
                        saveScript()
                    }
                }
            } message: {
                Text(errorMessage)
            }
            .onAppear {
                loadScriptData()
            }
        }
        .navigationViewStyle(.stack)
    }

    // MARK: - Data Loading

    private func loadScriptData() {
        if let script = script {
            scriptName = script.name ?? ""
            scriptBody = script.body ?? ""
        }
    }

    // MARK: - Save Logic

    private func saveScript() {
        let trimmedName = scriptName.trimmingCharacters(in: .whitespaces)

        guard !trimmedName.isEmpty else {
            errorMessage = "Script name cannot be empty"
            showRetryOption = false
            showingErrorAlert = true
            return
        }

        let scriptDataService = ScriptDataService(context: viewContext)

        do {
            if let existingScript = script {
                // Edit mode - update existing script
                try scriptDataService.updateScript(
                    existingScript,
                    name: trimmedName,
                    body: scriptBody.isEmpty ? nil : scriptBody
                )
            } else {
                // Create mode - create new script
                _ = try scriptDataService.createScript(
                    name: trimmedName,
                    body: scriptBody.isEmpty ? nil : scriptBody
                )
            }

            dismiss()
        } catch {
            // Show error with retry option for save failures
            errorMessage = error.localizedDescription
            showRetryOption = true
            showingErrorAlert = true
        }
    }
}

#Preview("Create Mode") {
    EditScriptView(script: nil)
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}

#Preview("Edit Mode") {
    let context = PersistenceController.preview.container.viewContext
    let fetchRequest = NSFetchRequest<Script>(entityName: "Script")
    let scripts = try? context.fetch(fetchRequest)

    return EditScriptView(script: scripts?.first)
        .environment(\.managedObjectContext, context)
}
