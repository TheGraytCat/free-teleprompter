//
//  ScriptListView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI
import CoreData

/// Main view displaying the list of all scripts
struct ScriptListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var scripts: [Script] = []
    @State private var showingCreateSheet = false
    @State private var errorMessage: String?
    @State private var showingError = false

    private let scriptDataService: ScriptDataService

    init() {
        self.scriptDataService = ScriptDataService()
    }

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
                        Image(systemName: "plus.circle")
                    }
                }
            }
            .sheet(isPresented: $showingCreateSheet, onDismiss: {
                loadScripts()
            }) {
                EditScriptView(script: nil)
                    .environment(\.managedObjectContext, viewContext)
            }
            .alert("Error", isPresented: $showingError) {
                Button("OK", role: .cancel) {}
            } message: {
                if let errorMessage = errorMessage {
                    Text(errorMessage)
                }
            }
            .onAppear {
                loadScripts()
            }
        }
    }

    // MARK: - Empty State View

    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Spacer()

            Text("No Scripts Yet")
                .font(.title2)
                .foregroundColor(.secondary)

            Button {
                showingCreateSheet = true
            } label: {
                Text("Create Script")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: 200)
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
    }

    // MARK: - Script List View

    private var scriptListView: some View {
        List {
            ForEach(scripts, id: \.id) { script in
                NavigationLink {
                    ViewScriptView(script: script)
                } label: {
                    ScriptRowView(scriptName: script.name ?? "Untitled")
                }
            }
        }
        .refreshable {
            loadScripts()
        }
    }

    // MARK: - Data Loading

    private func loadScripts() {
        do {
            scripts = try scriptDataService.fetchAllScripts()
        } catch {
            errorMessage = error.localizedDescription
            showingError = true
        }
    }
}

#Preview {
    ScriptListView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
