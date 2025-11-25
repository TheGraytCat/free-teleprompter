# Tech Stack

## Platform

- **Target Platform:** iOS (iPhone only)
- **Minimum iOS Version:** Latest iOS
- **Device Support:** iPhone only (no iPad, no Mac Catalyst)

## Frameworks

### UI Framework
- **SwiftUI** — Native declarative UI framework for building the entire user interface
- **Standard iOS Components** — Use only built-in UIKit/SwiftUI components (no custom UI libraries)

### Data Persistence
- **SwiftData** — Apple's native persistence framework for local SQL storage
- **Local Only** — No iCloud sync, no cloud backend, all data stays on device

### Media Capture
- **AVFoundation** — Native framework for camera preview, video recording, and audio capture
- **PhotoKit** — For saving videos and integrating with iOS share sheet

## Architecture

- **Pattern:** MVVM (Model-View-ViewModel)
- **State Management:** SwiftUI's native state management (@State, @StateObject, @Observable)
- **Navigation:** SwiftUI NavigationStack

## Dependencies

- **External Dependencies:** None
- **Third-Party Libraries:** None
- **Package Manager:** Not required (no external packages)

## Permissions Required

| Permission | Usage |
|------------|-------|
| Camera | Recording video with teleprompter overlay |
| Microphone | Capturing audio during video recording |
| Photo Library (Add Only) | Saving recorded videos via share sheet |

## Testing Strategy

- **Automated Tests:** None
- **Testing Approach:** Manual testing only
- **Test Environments:** Physical iOS device and iOS Simulator

## Build & Distribution

- **IDE:** Xcode (latest stable version)
- **Build System:** Xcode default (Swift Package Manager for any future dependencies)
- **Distribution:** App Store only
- **Price:** Free (no IAP, no subscriptions, no ads)

## What We Are NOT Using

- No backend/server
- No cloud services
- No analytics
- No crash reporting services
- No third-party SDKs
- No advertisements
- No monetization frameworks
