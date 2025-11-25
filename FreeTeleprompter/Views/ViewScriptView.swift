import SwiftUI
import CoreData

/// A view for displaying script details with options to edit, delete, or record
struct ViewScriptView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.managedObjectContext) private var viewContext

    let script: Script

    @State private var showingDeleteAlert = false
    @State private var showingEditSheet = false
    @State private var showingErrorAlert = false
    @State private var errorMessage: String = ""
    @State private var showRetryOption = false
    @State private var navigateToRecording = false

    var body: some View {
        VStack(spacing: 0) {
            // Script body display with large, readable font
            ScrollView {
                Text(script.body ?? "")
                    .font(.system(size: 24))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .accessibilityLabel("Script Content")
                    .accessibilityValue(script.body ?? "Empty script")
            }

            // Record button at bottom
            NavigationLink(
                destination: TeleprompterRecordingView(script: script),
                isActive: $navigateToRecording
            ) {
                EmptyView()
            }
            .hidden()

            Button {
                navigateToRecording = true
            } label: {
                HStack {
                    Image(systemName: "record.circle")
                        .font(.title2)
                    Text("Record")
                        .font(.headline)
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.red)
                .cornerRadius(12)
            }
            .padding()
            .accessibilityLabel("Record")
            .accessibilityHint("Start teleprompter recording with this script")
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
                        .accessibilityLabel("More Options")
                }
            }
        }
        .sheet(isPresented: $showingEditSheet) {
            EditScriptView(script: script)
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
            Button("OK", role: .cancel) {
                showingErrorAlert = false
            }

            if showRetryOption {
                Button("Retry") {
                    deleteScript()
                }
            }
        } message: {
            Text(errorMessage)
        }
    }

    // MARK: - Delete Logic

    private func deleteScript() {
        let scriptDataService = ScriptDataService(context: viewContext)

        do {
            try scriptDataService.deleteScript(script)
            dismiss()
        } catch {
            // Show error with retry option for delete failures
            errorMessage = "Failed to delete script: \(error.localizedDescription)"
            showRetryOption = true
            showingErrorAlert = true
        }
    }
}

#Preview {
    let context = PersistenceController.preview.container.viewContext
    let fetchRequest = NSFetchRequest<Script>(entityName: "Script")
    let scripts = try? context.fetch(fetchRequest)

    if let firstScript = scripts?.first {
        return AnyView(ViewScriptView(script: firstScript)
            .environment(\.managedObjectContext, context))
    }
    return AnyView(Text("No scripts available")
        .environment(\.managedObjectContext, context))
}
