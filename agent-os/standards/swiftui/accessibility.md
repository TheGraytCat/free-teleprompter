## iOS accessibility best practices

- **Accessibility Labels**: Provide meaningful accessibilityLabel for all interactive and informative elements
- **Accessibility Hints**: Add accessibilityHint for complex interactions to explain what will happen
- **Accessibility Traits**: Apply correct traits (isButton, isHeader, isLink, isSelected) for VoiceOver context
- **Accessibility Value**: Use accessibilityValue for elements with state (sliders, toggles, progress)
- **Group Related Elements**: Use accessibilityElement(children: .combine) to group related content for logical navigation
- **Hide Decorative Elements**: Apply accessibilityHidden(true) to purely decorative images and elements
- **Dynamic Type**: Support Dynamic Type by using system fonts and avoiding fixed font sizes
- **Color Independence**: Never rely solely on color to convey information; use icons, text, or patterns
- **Contrast Ratios**: Maintain minimum 4.5:1 contrast for text, 3:1 for large text and UI components
- **Touch Target Size**: Ensure interactive elements are at least 44x44 points for comfortable tapping
- **Reduce Motion**: Respect accessibilityReduceMotion preference for users sensitive to animation
- **VoiceOver Testing**: Regularly test with VoiceOver enabled to verify the navigation flow makes sense
- **Accessibility Rotor**: Implement custom rotors for faster navigation in complex interfaces
- **Focus Management**: Manage accessibility focus appropriately when content changes or modals appear
