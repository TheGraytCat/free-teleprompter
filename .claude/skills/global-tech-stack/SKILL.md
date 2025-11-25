---
name: global-tech-stack
description: "PROACTIVELY USE THIS SKILL to ensure consistency with the approved iOS technology stack and architectural patterns. This skill defines the frameworks, libraries, and patterns to use throughout the application. Use this skill when: choosing UI framework (SwiftUI primary, UIKit fallback); bridging UIKit with UIViewRepresentable/UIViewControllerRepresentable; implementing MVVM architecture; choosing state management (@Observable iOS 17+, ObservableObject iOS 16); setting up navigation (NavigationStack with NavigationPath); implementing dependency injection via @Environment and custom EnvironmentKeys; choosing persistence (SwiftData iOS 17+, Core Data iOS 16); storing simple values (@AppStorage, UserDefaults); storing secrets (Keychain); implementing cloud sync (CloudKit); making network requests (URLSession + async/await); parsing JSON (Codable); loading images (AsyncImage or Kingfisher/SDWebImage); using concurrency (async/await, actors, TaskGroups); scheduling background work (BackgroundTasks framework); writing tests (XCTest, Swift Testing iOS 18+, XCUITest); setting up CI/CD (Xcode Cloud, Fastlane); distributing (TestFlight, App Store Connect). TRIGGER FILES: ALL project files - this skill ensures technology choices are consistent across the codebase."
---

## When to use this skill:

- ALWAYS when making technology or framework choices
- When building UI - use SwiftUI as primary framework
- When SwiftUI can't do something - fall back to UIKit
- When bridging UIKit - use UIViewRepresentable
- When architecting - follow MVVM pattern
- When managing state (iOS 17+) - use @Observable
- When managing state (iOS 16) - use ObservableObject
- When implementing navigation - use NavigationStack + NavigationPath
- When injecting dependencies - use @Environment
- When persisting data (iOS 17+) - use SwiftData
- When persisting data (iOS 16) - use Core Data
- When storing preferences - use @AppStorage / UserDefaults
- When storing secrets - use Keychain (never UserDefaults)
- When syncing to cloud - use CloudKit
- When making HTTP requests - use URLSession + async/await
- When parsing JSON - use Codable
- When loading remote images - use AsyncImage or caching library
- When doing async work - use async/await, actors, TaskGroups
- When scheduling background work - use BackgroundTasks
- When writing tests - use XCTest / Swift Testing
- When setting up CI/CD - use Xcode Cloud or Fastlane

# Global Tech Stack

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle global tech stack.

## Instructions

For details, refer to the information provided in this file:
[global tech stack](../../../agent-os/standards/global/tech-stack.md)
