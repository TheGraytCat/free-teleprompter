---
name: data-state-management
description: "PROACTIVELY USE THIS SKILL whenever working with application state, ViewModels, or reactive data flow in iOS. This skill defines best practices for @Observable, ObservableObject, state ownership, and MVVM architecture. Use this skill when: creating classes with @Observable macro (iOS 17+); creating ObservableObject classes with @Published properties; establishing single source of truth for state; designing parent-child state relationships; deciding between passing values vs @Binding; using actors for thread-safe shared state; creating custom EnvironmentKey and @Environment values; computing derived state from source data; implementing @AppStorage for UserDefaults persistence; designing ViewModels for testability with dependency injection; avoiding nested ObservableObjects. TRIGGER FILES: Files named *ViewModel.swift, *Store.swift, *State.swift, *Manager.swift; files in ViewModels/, Stores/, or State/ directories; ANY file containing @Observable, ObservableObject, @Published, @StateObject, @ObservedObject, @EnvironmentObject, or actor definitions for state management."
---

## When to use this skill:

- ANY time you create or edit a ViewModel class
- When you see or write `@Observable` macro (iOS 17+)
- When you see or write `ObservableObject` protocol conformance
- When adding `@Published` property wrappers
- When using `@StateObject` or `@ObservedObject` in views
- When using `@EnvironmentObject` for shared state
- When establishing a single source of truth pattern
- When deciding state ownership between views
- When passing data down as values vs `@Binding`
- When using `actor` keyword for concurrent state
- When creating custom `EnvironmentKey` types
- When using `@Environment` for dependency injection
- When computing derived values from source state
- When using `@AppStorage` for simple persistence
- When using `@SceneStorage` for scene state restoration
- When designing ViewModels with injected dependencies
- When refactoring to avoid nested ObservableObjects
- When implementing MVVM architecture patterns
- When working on *ViewModel.swift or *Store.swift files
- When editing files in ViewModels/ or State/ directories

# Data State Management

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle data state management.

## Instructions

For details, refer to the information provided in this file:
[data state management](../../../agent-os/standards/data/state-management.md)
