---
name: swiftui-views
description: "PROACTIVELY USE THIS SKILL when creating or editing ANY SwiftUI View struct. This skill defines best practices for view composition, state management, and performance optimization. Use this skill when: keeping view bodies small (extract when >30-40 lines); composing complex UIs from smaller focused subviews; using computed properties (var subview: some View) for simple extractions; using @ViewBuilder func methods for conditional or parameterized subviews; placing @State (keep private, close to usage, lift only when needed); using @Binding only when child must modify parent state; preferring closures over @Binding for action callbacks; using @Environment for data passing through many layers; creating custom EnvironmentKey for dependency injection; writing #Preview blocks for multiple states (loading, empty, error, success); creating previews for different device sizes; keeping view body purely declarative (logic in ViewModel); using LazyVStack/LazyHStack/LazyVGrid for scrolling performance; applying .animation() to specific values (not blanket withAnimation). TRIGGER FILES: ALL files containing struct X: View; all files in Views/, Screens/, Features/ directories; any .swift file with SwiftUI view code."
---

## When to use this skill:

- ALWAYS when creating or editing ANY SwiftUI View
- When view body exceeds 30-40 lines - extract subviews
- When building complex UI - compose from small views
- When extracting simple subviews - use computed properties
- When subviews need parameters - use @ViewBuilder methods
- When subviews are conditional - use @ViewBuilder methods
- When using @State - keep it private
- When using @State - keep it close to where it's used
- When child needs to modify parent - use @Binding
- When child just triggers action - use closure instead of @Binding
- When passing data through layers - use @Environment
- When injecting dependencies - create custom EnvironmentKey
- When writing previews - show multiple states
- When writing previews - test different device sizes
- When view body has logic - move it to ViewModel
- When scrolling long lists - use LazyVStack/LazyHStack
- When animating - apply to specific values, not globally
- When editing ANY struct: View file

# SwiftUI Views

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle swiftui views.

## Instructions

For details, refer to the information provided in this file:
[swiftui views](../../../agent-os/standards/swiftui/views.md)
