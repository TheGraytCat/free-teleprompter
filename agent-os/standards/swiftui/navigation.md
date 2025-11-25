## SwiftUI navigation best practices

- **NavigationStack**: Use NavigationStack (iOS 16+) over deprecated NavigationView for value-based navigation
- **NavigationPath**: Use NavigationPath for programmatic, type-erased navigation state management
- **Navigation Destination**: Define navigationDestination(for:) modifiers close to the NavigationStack, not deep in the hierarchy
- **Value-Based Navigation**: Navigate by appending values to NavigationPath rather than using boolean flags
- **Deep Linking**: Design navigation state to be serializable for deep link and state restoration support
- **Tab Navigation**: Use TabView for top-level navigation between major app sections
- **Sheet Presentation**: Use .sheet() for modal content, .fullScreenCover() when dismissal should be explicit
- **Navigation Title**: Set navigationTitle and navigationBarTitleDisplayMode appropriately for context
- **Toolbar Items**: Place toolbar items with proper placement (.topBarTrailing, .bottomBar, etc.)
- **Dismiss Action**: Use @Environment(\.dismiss) for programmatic dismissal in presented views
- **Coordinator Pattern**: Consider a Coordinator/Router for complex navigation flows spanning multiple screens
- **Back Navigation**: Preserve standard back navigation behavior; avoid hiding the back button without good reason
