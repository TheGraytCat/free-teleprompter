---
name: global-validation
description: "PROACTIVELY USE THIS SKILL whenever handling user input, form data, or data that needs verification before use. This skill defines best practices for input validation, type safety, and error feedback. Use this skill when: validating TextField input with formatters or onChange modifiers; implementing real-time validation feedback in forms; placing validation logic in ViewModels (not scattered in views); creating dedicated Validator types for complex rules; using Swift's type system to make invalid states unrepresentable (enums with associated values); handling optionals safely before force unwrapping; creating ValidationResult<T> types for validation outcomes; writing localized, user-friendly validation error messages; tracking per-field validation errors for precise feedback; implementing server-side validation for critical business rules (client validation is UX only); debouncing expensive validations (network checks, complex regex); announcing validation errors to VoiceOver for accessibility. TRIGGER FILES: Files containing TextField, Form, input handling; *Validator.swift files; ViewModel files with input processing; any code accepting user-provided data."
---

## When to use this skill:

- ANY time you handle user input
- When using TextField - add appropriate validation
- When input changes - validate with onChange or formatters
- When building forms - track validation state per field
- When placing validation logic - put it in ViewModels
- When validation is complex - create dedicated Validator types
- When designing types - make invalid states unrepresentable
- When using optionals - validate before force unwrapping
- When validation fails - return clear ValidationResult
- When showing errors - use localized, helpful messages
- When tracking errors - track per field, not globally
- When validating critical data - always validate server-side too
- When validation is expensive - debounce the checks
- When validation fails - announce to VoiceOver
- When writing form views or input handling code
- When editing *Validator.swift or input-related ViewModels

# Global Validation

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle global validation.

## Instructions

For details, refer to the information provided in this file:
[global validation](../../../agent-os/standards/global/validation.md)
