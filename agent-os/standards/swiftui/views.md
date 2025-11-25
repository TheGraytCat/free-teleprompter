## SwiftUI view best practices

- **Small, Focused Views**: Extract subviews when a view body exceeds ~30-40 lines; each view should have a single responsibility
- **View Composition**: Build complex UIs by composing smaller views rather than creating monolithic view bodies
- **Computed Properties for Subviews**: Use computed properties (var someView: some View) for subviews that don't need parameters
- **Extract to Methods**: Use @ViewBuilder methods for conditional or parameterized subview logic
- **State Ownership**: Keep @State private and as close to where it's used as possible; lift state up only when needed
- **Binding for Two-Way**: Use @Binding only when child views need to modify parent state; prefer closures for actions
- **Environment for Deep Passing**: Use @Environment and custom EnvironmentKeys instead of passing data through many layers
- **Preview Coverage**: Create previews for different states (loading, empty, error, populated) and device sizes
- **Avoid Logic in Body**: Keep view body declarative; move complex logic to ViewModels or computed properties
- **Lazy Loading**: Use LazyVStack/LazyHStack/LazyVGrid for long scrolling lists to optimize performance
- **Animation Placement**: Apply animations at the appropriate scope - on specific values or transitions, not blanket withAnimation
