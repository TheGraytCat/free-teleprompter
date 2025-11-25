//
//  ViewScriptView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI
import CoreData

/// View for displaying a script with edit, delete, and record actions
struct ViewScriptView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.managedObjectContext) private var viewContext

    let script: Script

    @State private var showingEditSheet = false
    @State private var showingDeleteAlert = false
    @State private var showingErrorAlert = false
    @State private var errorMessage: String = ""
    @State private var navigateToRecording = false

    private let scriptDataService: ScriptDataService

    init(script: Script) {
        self.script = script
        self.scriptDataService = ScriptDataService()
    }

    var body: some View {
        VStack(spacing: 0) {
            // Script body display
            ScrollView {
                Text(script.body ?? "")
                    .font(.system(size: 24))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
            }

            // Record button at bottom
            NavigationLink(destination: TeleprompterRecordingView(script: script), isActive: $navigateToRecording) {
                EmptyView()
            }
            .hidden()

            Button {
                navigateToRecording = true
            } label: {
                Label("Record", systemImage: "record.circle")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .padding()
        }
        .navigationTitle(script.name ?? "Script")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Menu {
                    Button {
                        showingEditSheet = true
                    } label: {
                        Label("Edit", systemImage: "pencil")
                    }

                    Button(role: .destructive) {
                        showingDeleteAlert = true
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showingEditSheet, onDismiss: {
            // Refresh the view after editing
            viewContext.refresh(script, mergeChanges: true)
        }) {
            EditScriptView(script: script)
                .environment(\.managedObjectContext, viewContext)
        }
        .alert("Delete Script?", isPresented: $showingDeleteAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                deleteScript()
            }
        } message: {
            Text("This action cannot be undone.")
        }
        .alert("Error", isPresented: $showingErrorAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorMessage)
        }
    }

    // MARK: - Private Methods

    /// Deletes the script and navigates back to the home screen
    private func deleteScript() {
        do {
            try scriptDataService.deleteScript(script)
            dismiss()
        } catch let error as ScriptDataError {
            errorMessage = error.localizedDescription
            showingErrorAlert = true
        } catch {
            errorMessage = "An unexpected error occurred. Please try again."
            showingErrorAlert = true
        }
    }
}

#Preview {
    let context = PersistenceController.preview.container.viewContext
    let script = Script(context: context)
    script.id = UUID()
    script.name = "Preview Script"
    script.body = "This is a preview"
    script.createdAt = Date()
    script.updatedAt = Date()

    return NavigationView {
        ViewScriptView(script: script)
    }
}
