## iOS unit testing best practices

- **Write Minimal Tests During Development**: Focus on feature implementation first; add strategic tests at logical completion points
- **Test ViewModels, Not Views**: Unit test ViewModel logic; use UI tests for view behavior
- **Test Core User Flows**: Prioritize tests for critical business logic and primary user workflows
- **Swift Testing for New Tests**: Use Swift Testing framework (@Test, #expect) for iOS 18+; XCTest for earlier
- **Arrange-Act-Assert Pattern**: Structure tests clearly with setup, execution, and verification phases
- **Descriptive Test Names**: Name tests to describe the scenario and expected outcome (testLoginWithValidCredentials_succeeds)
- **One Assertion Per Test**: Keep tests focused on a single behavior to make failures easy to diagnose
- **Mock External Dependencies**: Use protocols and mock implementations to isolate units from network, database, etc.
- **Async Testing**: Use await for async code; use expectations only when testing delegate patterns or Combine
- **Test Data Factories**: Create factory methods or fixtures for test data to keep tests readable
- **Fast Execution**: Keep unit tests fast (milliseconds); slow tests reduce developer feedback loop
- **No Network Calls**: Unit tests should never make real network requests; mock URLProtocol or use dependency injection
