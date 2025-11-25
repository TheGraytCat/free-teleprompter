## iOS validation best practices

- **Input Validation at Entry**: Validate user input immediately in the view layer for instant feedback using TextField formatters and onChange modifiers
- **Model-Level Validation**: Implement validation logic in ViewModels or dedicated Validator types, not scattered throughout views
- **Type Safety**: Leverage Swift's type system to make invalid states unrepresentable; use enums with associated values
- **Optional Handling**: Use optionals to represent potentially missing data; validate before force unwrapping
- **Custom Validation Types**: Create dedicated validation result types (e.g., ValidationResult<T>) for complex validation logic
- **Localized Error Messages**: Return user-friendly, localized error messages that explain how to fix the issue
- **Field-Specific Errors**: Track validation errors per field for precise feedback in forms
- **Server-Side Confirmation**: Always validate critical business rules server-side; client validation is for UX only
- **Debounced Validation**: For expensive validations (network checks, complex regex), debounce input to avoid excessive calls
- **Accessibility Announcements**: Announce validation errors to VoiceOver users using accessibility notifications
