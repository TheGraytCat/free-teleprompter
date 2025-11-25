---
name: global-coding-style
description: "PROACTIVELY USE THIS SKILL for ALL Swift code to ensure clean, idiomatic, and maintainable code following Apple's API Design Guidelines. This skill defines naming conventions, code organization, and Swift-specific patterns. Use this skill when: naming ANY type, protocol, method, property, or variable; choosing camelCase vs PascalCase; deciding between struct and class; designing protocols and protocol extensions with default implementations; handling optionals with guard, if-let, or nil-coalescing; avoiding force unwrapping (!) except in IBOutlets or tests; setting access control (private, fileprivate, internal, public, open); writing async/await code with structured concurrency; using TaskGroup for parallel async work; choosing property wrappers (@State, @Binding, @Published, @AppStorage); writing closures with trailing closure syntax; using $0, $1 shorthand in simple closures; organizing code with extensions; adding // MARK: comments for Xcode navigation; deleting dead code instead of commenting it out; applying DRY principle to eliminate duplication. TRIGGER FILES: ALL .swift files in the project. This skill applies universally to any Swift code being written or edited."
---

## When to use this skill:

- ALWAYS when writing or editing ANY .swift file
- When naming types - use PascalCase (MyClass, MyProtocol)
- When naming methods/properties/variables - use camelCase
- When deciding struct vs class for a new type
- When designing protocols for shared behavior
- When adding default implementations via protocol extensions
- When handling optionals - prefer guard for early exit
- When using if-let for conditional binding
- When tempted to force unwrap (!) - find alternatives
- When deciding access levels (private first, widen as needed)
- When writing async functions with async/await
- When using Task, TaskGroup, or actors
- When using @State, @Binding, @Published, @AppStorage
- When writing closures - use trailing closure syntax
- When closures are simple - use $0, $1 shorthand
- When organizing a file - group with extensions
- When navigating large files - add // MARK: comments
- When you see unused code - DELETE IT
- When you see duplication - extract and reuse

# Global Coding Style

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle global coding style.

## Instructions

For details, refer to the information provided in this file:
[global coding style](../../../agent-os/standards/global/coding-style.md)
