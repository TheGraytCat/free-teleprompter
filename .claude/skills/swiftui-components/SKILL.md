---
name: swiftui-components
description: "PROACTIVELY USE THIS SKILL when creating reusable SwiftUI components, custom styles, or view modifiers. This skill defines best practices for building modular, maintainable UI pieces. Use this skill when: creating components with single responsibility (one purpose per component); designing initializers with configurable parameters and sensible defaults; creating custom ButtonStyle structs for consistent button appearance; creating custom ToggleStyle, TextFieldStyle, LabelStyle, or ProgressViewStyle; extracting repeated modifier chains into custom ViewModifier structs; building generic container components (CardView<Content: View>); defining protocols to describe component behaviors; organizing related components under namespace (enum Components { }); adding /// documentation comments explaining usage; designing components to adapt to container size (avoid hardcoded dimensions); keeping component @State private; exposing only necessary @Binding or callbacks; handling loading states with skeletons or placeholders; handling error states gracefully within components. TRIGGER FILES: Files in Components/, UI/, Shared/ directories; files named *Style.swift, *Modifier.swift, *Button.swift, *Card.swift; any file creating reusable view components."
---

## When to use this skill:

- When creating ANY reusable SwiftUI component
- When a component does too much - split it (single responsibility)
- When designing init() - use parameters with defaults
- When styling buttons - create custom ButtonStyle
- When styling toggles - create custom ToggleStyle
- When styling text fields - create custom TextFieldStyle
- When modifiers repeat - extract to custom ViewModifier
- When building containers - use generics (<Content: View>)
- When components share behavior - define a protocol
- When organizing components - use namespace enums
- When creating components - add /// documentation
- When sizing - let components adapt to container
- When using @State in components - keep it private
- When parent needs updates - expose @Binding or closures
- When data is loading - show skeleton/placeholder
- When errors occur - handle gracefully in component
- When editing files in Components/, UI/, Shared/
- When creating *Style.swift or *Modifier.swift files

# SwiftUI Components

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle swiftui components.

## Instructions

For details, refer to the information provided in this file:
[swiftui components](../../../agent-os/standards/swiftui/components.md)
