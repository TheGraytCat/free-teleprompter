import SwiftUI
import CoreData

/// A view that displays a single script row in the script list
struct ScriptRowView: View {
    let script: Script

    var body: some View {
        Text(script.name ?? "Untitled Script")
            .font(.body)
    }
}

#Preview {
    let context = PersistenceController.preview.container.viewContext
    let fetchRequest = NSFetchRequest<Script>(entityName: "Script")
    let scripts = try? context.fetch(fetchRequest)

    return List {
        if let firstScript = scripts?.first {
            ScriptRowView(script: firstScript)
        }
    }
    .environment(\.managedObjectContext, context)
}
