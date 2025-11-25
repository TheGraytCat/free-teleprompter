//
//  ContentView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var scripts: [Script] = []
    @State private var statusMessage: String = "Ready to test Core Data"
    @State private var testScript: Script?

    private let scriptDataService: ScriptDataService

    init() {
        scriptDataService = ScriptDataService()
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Image(systemName: "text.viewfinder")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Free Teleprompter")
                    .font(.title)
                    .padding()

                Text(statusMessage)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()

                VStack(spacing: 10) {
                    Button("Test Create Script") {
                        testCreateScript()
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Test Fetch Scripts") {
                        testFetchScripts()
                    }
                    .buttonStyle(.bordered)

                    Button("Test Update Script") {
                        testUpdateScript()
                    }
                    .buttonStyle(.bordered)
                    .disabled(testScript == nil)

                    Button("Test Delete Script") {
                        testDeleteScript()
                    }
                    .buttonStyle(.bordered)
                    .disabled(testScript == nil)
                }

                if !scripts.isEmpty {
                    List(scripts, id: \.id) { script in
                        VStack(alignment: .leading) {
                            Text(script.name ?? "Untitled")
                                .font(.headline)
                            if let body = script.body {
                                Text(body)
                                    .font(.caption)
                                    .lineLimit(2)
                            }
                        }
                    }
                    .frame(height: 200)
                }
            }
            .navigationTitle("Core Data Test")
            .padding()
        }
    }

    private func testCreateScript() {
        do {
            let script = try scriptDataService.createScript(
                name: "Test Script \(Date().timeIntervalSince1970)",
                body: "This is a test script created at \(Date())"
            )
            testScript = script
            statusMessage = "Successfully created script: \(script.name ?? "")"
            testFetchScripts()
        } catch {
            statusMessage = "Failed to create script: \(error.localizedDescription)"
        }
    }

    private func testFetchScripts() {
        do {
            scripts = try scriptDataService.fetchAllScripts()
            statusMessage = "Successfully fetched \(scripts.count) script(s)"
        } catch {
            statusMessage = "Failed to fetch scripts: \(error.localizedDescription)"
        }
    }

    private func testUpdateScript() {
        guard let script = testScript else { return }
        do {
            try scriptDataService.updateScript(
                script,
                name: "\(script.name ?? "") - Updated",
                body: "\(script.body ?? "") [Modified at \(Date())]"
            )
            statusMessage = "Successfully updated script"
            testFetchScripts()
        } catch {
            statusMessage = "Failed to update script: \(error.localizedDescription)"
        }
    }

    private func testDeleteScript() {
        guard let script = testScript else { return }
        do {
            try scriptDataService.deleteScript(script)
            testScript = nil
            statusMessage = "Successfully deleted script"
            testFetchScripts()
        } catch {
            statusMessage = "Failed to delete script: \(error.localizedDescription)"
        }
    }
}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
