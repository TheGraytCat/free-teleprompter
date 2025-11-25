## iOS Tech Stack

### UI Framework
- **Primary**: SwiftUI (iOS 15+)
- **Fallback**: UIKit for complex custom components or when SwiftUI lacks capability
- **Integration**: UIViewRepresentable/UIViewControllerRepresentable for bridging

### Architecture
- **Pattern**: MVVM with Observable
- **State Management**: @Observable (iOS 17+) or ObservableObject with @Published
- **Navigation**: NavigationStack with NavigationPath for programmatic navigation
- **Dependency Injection**: Environment values and custom EnvironmentKeys

### Data & Persistence
- **Local Storage**: SwiftData (iOS 17+) or Core Data for complex models
- **Simple Persistence**: @AppStorage for UserDefaults, FileManager for documents
- **Keychain**: For sensitive data (tokens, credentials)
- **Cloud Sync**: CloudKit for user data synchronization

### Networking
- **HTTP Client**: URLSession with async/await
- **JSON Handling**: Codable with custom CodingKeys when needed
- **Image Loading**: AsyncImage or third-party (Kingfisher/SDWebImage) for caching

### Concurrency
- **Primary**: Swift Concurrency (async/await, actors, TaskGroups)
- **Background Work**: BackgroundTasks framework for scheduled work
- **Reactive**: Combine for event streams and bindings

### Testing
- **Unit Tests**: XCTest with Swift Testing (iOS 18+)
- **UI Tests**: XCUITest for critical user flows
- **Snapshot Tests**: Optional for visual regression testing

### Build & Distribution
- **CI/CD**: Xcode Cloud or Fastlane
- **Distribution**: TestFlight for beta, App Store Connect for production
