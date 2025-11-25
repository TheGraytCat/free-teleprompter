## iOS state management best practices

- **@Observable for iOS 17+**: Use the @Observable macro for view models; cleaner than ObservableObject with @Published
- **ObservableObject Legacy**: Use ObservableObject with @Published for iOS 16 and earlier support
- **Single Source of Truth**: Maintain one authoritative source for each piece of state; derive other values from it
- **State Ownership Hierarchy**: Parent views own state; pass read-only values or bindings down to children
- **ViewModel Per Feature**: Create one ViewModel per feature/screen; avoid god objects that manage everything
- **Actor for Shared State**: Use actors for thread-safe shared state in concurrent code
- **Environment for App-Wide**: Use @Environment for app-wide dependencies (authenticated user, settings, theme)
- **Minimize Published Properties**: Only mark properties @Published if views need to react to changes
- **Avoid Nested Observables**: Don't nest ObservableObjects; flatten structure or use explicit update mechanisms
- **Derived State**: Compute derived values rather than storing and syncing redundant state
- **State Restoration**: Save critical state for app restoration using @AppStorage or scene storage
- **Testing Considerations**: Design ViewModels to be testable by injecting dependencies via initializer
