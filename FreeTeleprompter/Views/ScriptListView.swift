import SwiftUI
import CoreData

/// The main home screen view that displays a list of all scripts
struct ScriptListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Script.updatedAt, ascending: false)],
        animation: .default
    )
    private var scripts: FetchedResults<Script>
    @State private var showingCreateSheet = false

    var body: some View {
        NavigationView {
            Group {
                if scripts.isEmpty {
                    emptyStateView
                } else {
                    scriptListView
                }
            }
            .navigationTitle("Scripts")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingCreateSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingCreateSheet) {
                EditScriptView(script: nil)
            }
        }
        .navigationViewStyle(.stack)
    }

    // MARK: - Empty State View

    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Text("No Scripts Yet")
                .font(.title2)
                .foregroundStyle(.secondary)

            Button {
                showingCreateSheet = true
            } label: {
                Text("Create Script")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.accentColor)
                    .cornerRadius(10)
            }
        }
    }

    // MARK: - Script List View

    private var scriptListView: some View {
        List {
            ForEach(scripts) { script in
                NavigationLink {
                    ViewScriptView(script: script)
                } label: {
                    ScriptRowView(script: script)
                }
            }
        }
    }
}

#Preview("Empty State") {
    ScriptListView()
        .environment(\.managedObjectContext, PersistenceController(inMemory: true).container.viewContext)
}

#Preview("With Scripts") {
    ScriptListView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
