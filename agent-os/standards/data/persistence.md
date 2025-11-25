## iOS data persistence best practices

- **SwiftData for New Projects**: Use SwiftData (iOS 17+) for new projects; use Core Data for iOS 16 and earlier support
- **Model Definition**: Define @Model classes with clear property types; use @Attribute for customization
- **Relationships**: Define relationships explicitly with @Relationship; specify delete rules (.cascade, .nullify, .deny)
- **Model Container Setup**: Configure ModelContainer at app launch; inject via environment for testability
- **Background Operations**: Perform heavy data operations on background ModelContexts to avoid UI blocking
- **Fetch Descriptors**: Use FetchDescriptor with predicates and sort descriptors for efficient querying
- **Migration Strategy**: Plan schema migrations from the start; use lightweight migration when possible
- **Unique Constraints**: Define unique constraints on natural keys to prevent duplicates
- **Optional Properties**: Use optionals deliberately; consider if nil is a valid business state
- **Transient Properties**: Mark computed or derived properties that shouldn't be persisted
- **CloudKit Sync**: When using CloudKit, design models with sync conflicts in mind; use record change tokens
- **Data Validation**: Validate data before saving; handle save errors gracefully with user feedback
