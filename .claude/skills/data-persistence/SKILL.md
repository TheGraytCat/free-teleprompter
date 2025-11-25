---
name: data-persistence
description: "PROACTIVELY USE THIS SKILL whenever working with local data storage, databases, or persistent data in iOS. This skill defines best practices for SwiftData, Core Data, and local storage solutions. Use this skill when: defining @Model classes for SwiftData; adding @Attribute or @Relationship macros; configuring ModelContainer at app startup; injecting ModelContext via environment; performing CRUD operations on persistent models; using FetchDescriptor with predicates and sort descriptors; writing #Predicate expressions; planning or implementing schema migrations; defining unique constraints on models; marking properties as @Transient; syncing with CloudKit and handling conflicts; validating data before modelContext.save(); using background ModelContext for heavy operations. Also applies to Core Data: NSManagedObject subclasses, NSPersistentContainer setup, NSFetchRequest queries, NSPredicate filters. TRIGGER FILES: Files containing @Model or NSManagedObject; files in Persistence/, Database/, Storage/, or Data/ directories; .xcdatamodeld files; files named *Repository.swift, *Store.swift, *DataManager.swift, or any file working with SwiftData or Core Data."
---

## When to use this skill:

- ANY time you work with SwiftData or Core Data
- When you see or write `@Model`, `@Attribute`, `@Relationship` macros
- When configuring `ModelContainer` or `ModelConfiguration`
- When injecting `ModelContext` via SwiftUI environment
- When using `@Environment(\.modelContext)` in views
- When performing insert, update, delete operations on models
- When writing `FetchDescriptor` queries
- When using `#Predicate` macro for type-safe queries
- When adding `SortDescriptor` for query ordering
- When planning database schema changes/migrations
- When adding `@Attribute(.unique)` constraints
- When marking properties as `@Transient`
- When implementing CloudKit sync with SwiftData
- When handling sync conflicts and merge policies
- When calling `modelContext.save()` or handling save errors
- When using background contexts for performance
- When working with Core Data NSManagedObject classes
- When setting up NSPersistentContainer
- When writing NSFetchRequest or NSPredicate
- When editing files in Persistence/, Database/, Data/ directories

# Data Persistence

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle data persistence.

## Instructions

For details, refer to the information provided in this file:
[data persistence](../../../agent-os/standards/data/persistence.md)
