//
//  ScriptRowView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI

/// A simple row view that displays a script name
struct ScriptRowView: View {
    let scriptName: String

    var body: some View {
        Text(scriptName)
            .font(.body)
            .padding(.vertical, 4)
    }
}

#Preview {
    List {
        ScriptRowView(scriptName: "Product Demo")
        ScriptRowView(scriptName: "Morning Greeting")
        ScriptRowView(scriptName: "Tutorial Script")
    }
}
