## iOS UI testing best practices

- **Test Critical Flows Only**: UI tests are slow; reserve them for essential user journeys (onboarding, checkout, login)
- **Accessibility Identifiers**: Add accessibilityIdentifier to elements that need to be targeted in UI tests
- **Page Object Pattern**: Encapsulate screen interactions in Page Object classes for maintainable tests
- **Stable Element Queries**: Query elements by accessibility identifier, not by index or text that might change
- **Wait for Elements**: Use waitForExistence(timeout:) for elements that appear asynchronously
- **Reset State**: Ensure app starts in a clean, known state for each test; use launch arguments for test configuration
- **Mock Server Responses**: Use a mock server or URLProtocol to control network responses during UI tests
- **Avoid Sleep**: Never use Thread.sleep; use proper waiting mechanisms for asynchronous events
- **Screenshots on Failure**: Capture screenshots on test failure for debugging; Xcode does this automatically
- **Test on Multiple Devices**: Run UI tests on different device sizes to catch layout issues
- **Localization Testing**: Test with different languages to catch truncation and layout problems
- **Performance Testing**: Use XCTest's measure blocks for performance-critical operations
