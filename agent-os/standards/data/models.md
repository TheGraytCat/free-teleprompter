## iOS data model best practices

- **Struct for Value Types**: Use structs for data transfer objects (DTOs), view models, and immutable data
- **Class for Identity**: Use classes when you need reference semantics, identity, or inheritance
- **Codable Conformance**: Make API models Codable; separate network DTOs from domain models if mappings differ
- **Hashable and Equatable**: Implement Hashable for models used in Sets or as Dictionary keys; Equatable for comparison
- **Identifiable for Lists**: Conform to Identifiable for models displayed in SwiftUI Lists and ForEach
- **Sendable for Concurrency**: Mark models as Sendable when they'll cross actor boundaries
- **Immutable by Default**: Prefer let properties; use var only when mutation is required
- **Computed Properties**: Use computed properties for derived values instead of storing redundant data
- **Factory Methods**: Provide static factory methods for common configurations or test fixtures
- **Nested Types**: Group related types (enums, nested structs) within the parent type for better organization
- **Documentation**: Document model properties with /// comments, especially for non-obvious fields
- **Default Values**: Provide sensible default values in initializers where appropriate
- **Validation**: Add validation in initializers or factory methods; use failable initializers when construction can fail
