---
name: data-models
description: "PROACTIVELY USE THIS SKILL whenever working with Swift data structures, model definitions, or type design. This skill defines best practices for creating structs, classes, DTOs, and domain models in iOS applications. Use this skill when: creating ANY new struct or class that represents data; adding Codable conformance for JSON/API parsing; implementing Hashable, Equatable, or Comparable protocols; adding Identifiable for SwiftUI ForEach and List usage; marking types as Sendable for async/actor code; designing immutable value types with let properties; adding computed properties for derived values; writing custom initializers or failable init?(); creating static factory methods for common configurations; organizing nested types (enums, structs) within parent types; documenting model properties with /// comments. TRIGGER FILES: Any .swift file containing struct or class definitions, files in Models/ or DTOs/ directories, files named *Model.swift, *DTO.swift, *Entity.swift, *Response.swift, *Request.swift, or any file that defines data structures for the application."
---

## When to use this skill:

- ANY time you create a new struct or class that holds data
- When you see or write `struct` or `class` keywords for data types
- When adding `: Codable`, `: Decodable`, or `: Encodable` conformance
- When implementing `: Hashable`, `: Equatable`, or `: Comparable`
- When adding `: Identifiable` for SwiftUI list compatibility
- When marking types as `: Sendable` for concurrency safety
- When designing types with `let` vs `var` properties
- When adding computed properties (`var x: Type { ... }`)
- When writing initializers or failable initializers (`init?`)
- When creating factory methods (`static func make...`)
- When defining `CodingKeys` enums for JSON mapping
- When organizing nested types within a parent type
- When working with files in Models/, DTOs/, Entities/ directories
- When editing *Model.swift, *DTO.swift, *Entity.swift files
- When creating API response or request model types

# Data Models

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle data models.

## Instructions

For details, refer to the information provided in this file:
[data models](../../../agent-os/standards/data/models.md)
