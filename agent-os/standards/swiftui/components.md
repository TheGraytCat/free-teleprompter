## SwiftUI component best practices

- **Single Responsibility**: Each component should have one clear purpose and encapsulate its own logic
- **Configurable via Init**: Accept configuration through initializer parameters with sensible defaults
- **Style Conformance**: Create custom ButtonStyle, ToggleStyle, TextFieldStyle for consistent styling across the app
- **ViewModifier for Reuse**: Extract repeated modifier chains into custom ViewModifiers for DRY code
- **Generic Where Appropriate**: Use generics for flexible container components (e.g., CardView<Content: View>)
- **Protocol-Driven**: Define protocols for component behaviors to enable testing and flexibility
- **Namespace with Extensions**: Group related components under a namespace using enums or extensions
- **Documentation Comments**: Add /// documentation comments explaining component purpose, parameters, and usage examples
- **Size Flexibility**: Design components to adapt to their container; avoid hardcoded sizes unless necessary
- **State Encapsulation**: Keep component-specific state internal; expose only necessary callbacks or bindings
- **Error States**: Handle and display error states gracefully within components
- **Loading States**: Include loading state handling for async components with appropriate skeleton/placeholder views
