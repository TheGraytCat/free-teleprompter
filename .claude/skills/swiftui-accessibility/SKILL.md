---
name: swiftui-accessibility
description: "PROACTIVELY USE THIS SKILL whenever building SwiftUI views to ensure they are accessible to all users including those using VoiceOver, Switch Control, or other assistive technologies. This skill defines iOS-specific accessibility best practices. Use this skill when: adding .accessibilityLabel() to buttons, images, and custom controls; adding .accessibilityHint() to explain what actions do; applying .accessibilityAddTraits(.isButton, .isHeader, .isLink, .isSelected); setting .accessibilityValue() for sliders, toggles, steppers, progress views; grouping related content with .accessibilityElement(children: .combine); hiding decorative elements with .accessibilityHidden(true); supporting Dynamic Type by using system fonts (never fixed sizes); ensuring information isn't conveyed by color alone; checking contrast ratios (4.5:1 text, 3:1 large text/UI); sizing touch targets at minimum 44x44 points; respecting @Environment(\\.accessibilityReduceMotion); implementing custom .accessibilityRotor for complex lists; managing .accessibilityFocused when content changes. TRIGGER FILES: ALL SwiftUI View files; any file with struct X: View; files in Views/, Screens/, Components/ directories; any file creating buttons, forms, lists, or interactive elements."
---

## When to use this skill:

- ALWAYS when creating ANY SwiftUI View
- When adding buttons - add .accessibilityLabel()
- When using SF Symbols - verify they have labels
- When images are informative - add .accessibilityLabel()
- When images are decorative - add .accessibilityHidden(true)
- When controls do something - add .accessibilityHint()
- When elements have traits - use .accessibilityAddTraits()
- When controls have values - use .accessibilityValue()
- When content is related - group with .accessibilityElement(children:)
- When using text - use system fonts for Dynamic Type
- When using colors - don't rely on color alone
- When choosing colors - verify contrast ratios
- When sizing tap targets - minimum 44x44 points
- When using animations - check accessibilityReduceMotion
- When building complex lists - consider custom rotors
- When content changes - manage accessibility focus
- When testing - always test with VoiceOver enabled
- When editing ANY View struct file

# SwiftUI Accessibility

This Skill provides Claude Code with specific guidance on how to adhere to coding standards as they relate to how it should handle swiftui accessibility.

## Instructions

For details, refer to the information provided in this file:
[swiftui accessibility](../../../agent-os/standards/swiftui/accessibility.md)
