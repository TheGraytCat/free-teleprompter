---
name: swiftui-navigation
description: "PROACTIVELY USE THIS SKILL when implementing navigation, screen transitions, or modal presentations in SwiftUI. This skill defines best practices for modern NavigationStack-based navigation patterns. Use this skill when: setting up NavigationStack (not deprecated NavigationView); managing navigation state with NavigationPath; placing .navigationDestination(for:) modifiers near NavigationStack (not deep in hierarchy); implementing value-based navigation (append to path, not boolean flags); designing navigation state to be Codable for deep linking and state restoration; using TabView for top-level app sections; presenting modals with .sheet(); using .fullScreenCover() when dismissal must be explicit; setting .navigationTitle() and .navigationBarTitleDisplayMode(); placing .toolbar items with correct ToolbarItemPlacement (.topBarTrailing, .bottomBar, .keyboard); using @Environment(\\.dismiss) for programmatic dismissal; implementing Coordinator/Router patterns for complex multi-screen flows; preserving standard back button behavior. TRIGGER FILES: Files containing NavigationStack, NavigationPath, NavigationLink, TabView, .sheet, .fullScreenCover; files in Navigation/, Coordinators/, Routers/ directories; root app views; any file implementing screen-to-screen transitions."
---

## When to use this skill:

- When setting up app navigation structure
- When using navigation - use NavigationStack (iOS 16+)
- When you see NavigationView - migrate to NavigationStack
- When managing nav state - use NavigationPath
- When defining destinations - place .navigationDestination near stack
- When navigating - append values to path (not boolean flags)
- When supporting deep links - make nav state Codable
- When restoring state - serialize/deserialize NavigationPath
- When building tab-based apps - use TabView
- When presenting modals - use .sheet()
- When modal needs explicit dismiss - use .fullScreenCover()
- When setting titles - use .navigationTitle()
- When adding nav bar buttons - use .toolbar with placement
- When dismissing views - use @Environment(\\.dismiss)
- When navigation is complex - use Coordinator/Router pattern
- When customizing back button - preserve standard behavior
- When editing any file with screen transitions
- When working in Navigation/, Coordinators/, Routers/ directories

# SwiftUI Navigation

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle swiftui navigation.

## Instructions

For details, refer to the information provided in this file:
[swiftui navigation](../../../agent-os/standards/swiftui/navigation.md)
