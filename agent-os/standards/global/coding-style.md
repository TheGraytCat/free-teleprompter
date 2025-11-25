## Swift coding style best practices

- **Swift Naming Conventions**: Follow Swift API Design Guidelines - use camelCase for methods and properties, PascalCase for types and protocols
- **Protocol-Oriented Design**: Prefer protocols over inheritance for shared behavior; use protocol extensions for default implementations
- **Value Types First**: Default to structs over classes unless you need reference semantics, inheritance, or Objective-C interoperability
- **Optionals Handling**: Use guard statements for early exits, if-let for conditional binding, and avoid force unwrapping except in controlled situations (IBOutlets, tests)
- **Access Control**: Start with the most restrictive access level (private) and only increase scope when necessary
- **Swift Concurrency**: Use async/await for asynchronous code; prefer structured concurrency with TaskGroups over unstructured tasks
- **Property Wrappers**: Leverage @State, @Binding, @Published, @AppStorage appropriately for their intended purposes
- **Closures**: Use trailing closure syntax for single closure parameters; use shorthand argument names ($0, $1) only for simple, obvious closures
- **Extensions**: Organize code with extensions to group related functionality; use MARK comments for navigation
- **Remove Dead Code**: Delete unused code, commented-out blocks, and imports rather than leaving them as clutter
- **DRY Principle**: Avoid duplication by extracting common logic into reusable functions, extensions, or protocols
