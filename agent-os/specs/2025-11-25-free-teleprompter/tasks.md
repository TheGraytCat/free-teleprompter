# Task Breakdown: Free Teleprompter iOS App

## Overview
Total Tasks: 36

This task breakdown organizes the development of a free iOS teleprompter app into logical phases. Since this is an MVP with manual testing only (no automated tests per spec), task groups focus on building functional components in dependency order.

## Task List

### Project Setup

#### Task Group 1: Xcode Project Configuration
**Dependencies:** None

- [x] 1.0 Complete project setup
  - [x] 1.1 Create new Xcode project
    - Project name: FreeTeleprompter
    - Interface: SwiftUI
    - Language: Swift
    - Storage: Core Data (enable checkbox)
    - Minimum deployment target: iOS 15.0
  - [x] 1.2 Configure project settings
    - Set Bundle Identifier
    - Lock orientation to Portrait only in project settings
    - Configure app icons placeholder
  - [x] 1.3 Add required Info.plist entries
    - NSCameraUsageDescription: "FreeTeleprompter needs camera access to show preview while recording"
    - NSMicrophoneUsageDescription: "FreeTeleprompter needs microphone access to record audio with your video"
    - NSPhotoLibraryAddUsageDescription: "FreeTeleprompter needs permission to save recorded videos to your Photo Library"
  - [x] 1.4 Create folder structure for organized codebase
    - Models/
    - Views/
    - ViewModels/
    - Services/
    - Utilities/
  - [x] 1.5 Verify project builds and runs on simulator

**Acceptance Criteria:**
- Project builds without errors
- App launches on iOS simulator
- Portrait orientation is locked
- Info.plist contains all required permission strings

---

### Data Layer

#### Task Group 2: Core Data Model and Persistence
**Dependencies:** Task Group 1

- [x] 2.0 Complete Core Data layer
  - [x] 2.1 Create Script entity in Core Data model
    - Attribute: id (UUID)
    - Attribute: name (String, non-optional)
    - Attribute: body (String, optional)
    - Attribute: createdAt (Date)
    - Attribute: updatedAt (Date)
  - [x] 2.2 Create ScriptDataService class
    - Implement fetchAllScripts() - returns scripts ordered by updatedAt descending
    - Implement createScript(name:body:) - creates new script with current timestamps
    - Implement updateScript(_:name:body:) - updates script and sets new updatedAt
    - Implement deleteScript(_:) - removes script from persistent store
    - Handle Core Data save errors with proper error propagation
  - [x] 2.3 Create PersistenceController singleton
    - Configure NSPersistentContainer
    - Provide shared instance for app-wide access
    - Provide preview instance for SwiftUI previews
  - [x] 2.4 Verify Core Data operations manually
    - Test create, read, update, delete operations
    - Verify data persists after app restart
    - **Note:** ScriptDataService.swift needs to be manually added to Xcode project (see TASK_GROUP_2_VERIFICATION.md)

**Acceptance Criteria:**
- [x] Script entity exists with all required attributes
- [x] CRUD operations work correctly
- [x] Scripts persist across app launches
- [x] Scripts are returned ordered by most recently modified

---

### Script Management UI

#### Task Group 3: Home Screen - Script List
**Dependencies:** Task Group 2

- [x] 3.0 Complete Home Screen UI
  - [x] 3.1 Create ScriptListView as main view
    - Use NavigationView for navigation (iOS 15 compatible)
    - Display List of scripts from Core Data
    - Each row shows script name only using ScriptRowView
    - Tap row navigates to ViewScriptScreen
  - [x] 3.2 Create ScriptRowView component
    - Display script name in standard list row style
    - Use system font with appropriate sizing
  - [x] 3.3 Implement navigation bar with add button
    - Title: "Scripts"
    - Trailing button: SF Symbol "plus"
    - Button navigates to EditScriptView in create mode
  - [x] 3.4 Implement empty state view
    - Centered placeholder text: "No Scripts Yet"
    - "Create Script" button below text
    - Button navigates to EditScriptView
  - [x] 3.5 Verify Home Screen functionality
    - Empty state shows when no scripts exist
    - Script list appears when scripts exist
    - Navigation to create/view works correctly

**Acceptance Criteria:**
- Scripts display in list ordered by most recently modified
- Empty state appears when no scripts exist
- Plus button navigates to create new script
- Tapping script row navigates to View Script screen

---

#### Task Group 4: Edit Script Screen
**Dependencies:** Task Group 2, Task Group 3

- [x] 4.0 Complete Edit Script Screen
  - [x] 4.1 Create EditScriptView as reusable screen
    - Accept optional Script parameter (nil = create mode, non-nil = edit mode)
    - Configure view title based on mode ("New Script" vs "Edit Script")
  - [x] 4.2 Implement script name text field
    - TextField at top of form
    - Placeholder: "Script Name"
    - Bind to local state variable
  - [x] 4.3 Implement script body text editor
    - Large TextEditor for multi-line input
    - Placeholder: "Enter your script..." (using overlay technique)
    - Bind to local state variable
    - Minimum height to fill available space
  - [x] 4.4 Implement navigation bar buttons
    - Cancel button (leading): dismisses without saving
    - Save button (trailing): validates and saves
    - Save button disabled when name is empty
  - [x] 4.5 Implement save logic
    - Validate name is non-empty
    - Create new script or update existing via ScriptDataService
    - Dismiss view and return to previous screen on success
    - Show alert on Core Data save failure
  - [x] 4.6 Verify Edit Script functionality
    - Create mode works with empty fields
    - Edit mode pre-populates existing script data
    - Save validation prevents empty name
    - Cancel discards changes

**Acceptance Criteria:**
- Screen works for both create and edit modes
- Name field validation prevents empty names
- Save persists to Core Data
- Cancel dismisses without saving
- Proper navigation back after save

---

#### Task Group 5: View Script Screen
**Dependencies:** Task Group 3, Task Group 4

- [x] 5.0 Complete View Script Screen
  - [x] 5.1 Create ViewScriptView
    - Accept Script as required parameter
    - Display script name in navigation title
  - [x] 5.2 Implement script body display
    - ScrollView for long scripts
    - Text view with minimum 24pt font
    - Large, readable formatting
  - [x] 5.3 Add Record button
    - Prominent button placement (bottom of screen or toolbar)
    - Use SF Symbol "record.circle" or similar
    - Navigates to TeleprompterRecordingView
  - [x] 5.4 Add Edit button in navigation bar
    - SF Symbol "pencil" or text "Edit"
    - Navigates to EditScriptView in edit mode
  - [x] 5.5 Implement Delete functionality
    - Delete button with SF Symbol "trash" or text
    - Trigger confirmation alert before deletion
    - Alert: "Delete Script?" with Cancel and Delete actions
    - On confirm: delete via ScriptDataService, navigate back to Home
  - [x] 5.6 Verify View Script functionality
    - Script displays correctly
    - Edit navigation works
    - Delete confirmation and action work
    - Record button navigates to recording screen

**Acceptance Criteria:**
- Script body displays in large readable font (24pt+)
- Navigation title shows script name
- Edit button opens Edit Script screen
- Delete shows confirmation, then removes script and navigates home
- Record button navigates to Teleprompter Recording screen

---

### Camera and Recording Layer

#### Task Group 6: Camera Service Foundation
**Dependencies:** Task Group 1

- [x] 6.0 Complete Camera Service foundation
  - [x] 6.1 Create CameraService class
    - Implement as ObservableObject for SwiftUI binding
    - Manage AVCaptureSession lifecycle
    - Published properties for camera state
  - [x] 6.2 Implement camera permission handling
    - Check current authorization status
    - Request camera permission with completion handler
    - Provide method to open Settings app if denied
  - [x] 6.3 Configure AVCaptureSession for preview
    - Set sessionPreset for high quality video
    - Add video input from front camera (default)
    - Configure AVCaptureVideoPreviewLayer
  - [x] 6.4 Implement camera switching
    - Method to toggle between front and rear cameras
    - Reconfigure session with new camera input
    - Track current camera position
  - [x] 6.5 Handle camera unavailable scenarios
    - Detect simulator environment
    - Provide placeholder state for UI
    - Error state for camera initialization failures
  - [x] 6.6 Verify camera preview functionality
    - Preview displays on physical device
    - Camera switching works
    - Simulator shows appropriate placeholder

**Acceptance Criteria:**
- [x] Camera permission is properly requested
- [x] Camera preview displays correctly
- [x] Front/rear camera toggle works
- [x] Graceful handling when camera unavailable (simulator)

---

#### Task Group 7: Video Recording Service
**Dependencies:** Task Group 6

- [x] 7.0 Complete Video Recording Service
  - [x] 7.1 Extend CameraService with recording capabilities
    - Add AVCaptureVideoDataOutput and AVCaptureAudioDataOutput
    - Configure outputs for recording
  - [x] 7.2 Implement microphone permission handling
    - Check audio authorization status
    - Request microphone permission before recording
    - Handle denial with Settings redirect option
  - [x] 7.3 Implement AVAssetWriter setup
    - Create AVAssetWriter for .mov file output
    - Configure AVAssetWriterInput for video at device resolution
    - Configure AVAssetWriterInput for audio with AAC encoding
    - Generate unique temporary file URL for each recording
  - [x] 7.4 Implement recording start logic
    - Start AVAssetWriter
    - Begin capturing video and audio frames
    - Track recording state via published property
  - [x] 7.5 Implement recording stop logic
    - Finish writing to AVAssetWriter
    - Provide completion handler with file URL
    - Handle errors during finalization
  - [x] 7.6 Implement app backgrounding behavior
    - Observe UIApplication.willResignActiveNotification
    - Automatically stop recording and save when app backgrounds
  - [x] 7.7 Implement temporary file cleanup
    - Method to delete temporary video file
    - Clean up on recording cancellation or after share
  - [x] 7.8 Verify recording functionality
    - Video records with audio
    - File saves to temporary directory
    - Background handling works correctly

**Acceptance Criteria:**
- [x] Video records at device native resolution
- [x] Audio records with AAC encoding
- [x] Recording stops and saves when app backgrounds
- [x] Temporary files are properly managed

---

### Teleprompter UI

#### Task Group 8: Teleprompter Overlay Component
**Dependencies:** Task Group 5

- [x] 8.0 Complete Teleprompter Overlay Component
  - [x] 8.1 Create TeleprompterOverlayView
    - Accept script body text as parameter
    - Accept binding for scroll offset
    - Accept scroll speed binding
  - [x] 8.2 Implement text display area
    - Position in upper ~40% of screen
    - Semi-transparent black background (~70% opacity)
    - Large white text, easily readable
  - [x] 8.3 Implement auto-scroll functionality
    - Timer-based scrolling using scroll speed value
    - Speed range 1-10, default 5
    - Scrolling from bottom to top (text moves up)
    - Start/stop scroll based on recording state
  - [x] 8.4 Implement manual drag gesture
    - DragGesture on text overlay area
    - User can reposition scroll position
    - Auto-scroll continues from new position after drag ends
  - [x] 8.5 Handle empty script state
    - Display warning message when script body is empty
    - Allow recording to proceed despite warning
  - [x] 8.6 Verify teleprompter overlay functionality
    - Text displays and scrolls correctly
    - Manual drag repositions text
    - Speed changes affect scroll rate

**Acceptance Criteria:**
- [x] Text overlay appears in upper portion of screen
- [x] Background is 70% opacity black
- [x] Text auto-scrolls at configurable speed
- [x] Manual drag repositions, then auto-scroll continues
- [x] Empty script shows warning

---

#### Task Group 9: Teleprompter Recording Screen
**Dependencies:** Task Group 6, Task Group 7, Task Group 8

- [x] 9.0 Complete Teleprompter Recording Screen
  - [x] 9.1 Create TeleprompterRecordingView
    - Accept Script as parameter
    - Full screen layout without safe area insets for camera
  - [x] 9.2 Integrate camera preview as background
    - Use CameraService for AVCaptureVideoPreviewLayer
    - Full screen camera preview
    - Handle camera unavailable state with placeholder
  - [x] 9.3 Overlay TeleprompterOverlayView on camera
    - Position in upper portion of screen
    - Layer above camera preview
  - [x] 9.4 Implement scroll speed slider control
    - Position at bottom of screen
    - Slider range 1-10, default 5
    - Numeric value display next to slider
    - Ephemeral setting (resets on screen exit)
  - [x] 9.5 Implement camera toggle button
    - SF Symbol "camera.rotate" or similar
    - Visible only before recording starts
    - Calls CameraService toggle method
  - [x] 9.6 Implement Record button (pre-recording state)
    - Red circular button, centered at bottom
    - SF Symbol "record.circle.fill"
    - Tapping starts recording via CameraService
  - [x] 9.7 Implement Stop button (recording state)
    - Red square button replaces Record button
    - SF Symbol "stop.fill"
    - Camera toggle hidden during recording
    - Text auto-scroll begins when recording starts
    - Tapping stops recording
  - [x] 9.8 Implement Done button (post-recording state)
    - Appears after recording stops
    - Presents share sheet with video file
  - [x] 9.9 Verify Teleprompter Recording Screen functionality
    - All states transition correctly
    - Recording captures video without teleprompter burned in
    - Share sheet presents after recording

**Acceptance Criteria:**
- [x] Camera preview displays as background
- [x] Teleprompter overlay visible on camera
- [x] Scroll speed adjustable via slider
- [x] Camera toggle works before recording
- [x] Record/Stop/Done flow works correctly
- [x] Recorded video does NOT contain teleprompter overlay

---

### Sharing and Permissions

#### Task Group 10: Share Sheet and Photo Library Integration
**Dependencies:** Task Group 9

- [x] 10.0 Complete Share Sheet Integration
  - [x] 10.1 Create ShareSheetView wrapper
    - Wrap UIActivityViewController for SwiftUI
    - Accept URL for video file
    - Handle completion with activity type result
  - [x] 10.2 Implement Photo Library save permission
    - Check PHPhotoLibrary authorization status
    - Request write-only access when user chooses to save
    - Handle denial with informative alert and Settings option
  - [x] 10.3 Integrate share sheet into recording flow
    - Present share sheet when Done button tapped
    - Include video file URL
    - Standard iOS share options (AirDrop, Save to Photos, Messages, etc.)
  - [x] 10.4 Implement post-share cleanup
    - Delete temporary video file after share completes
    - Delete file if user cancels share
    - Handle navigation back to previous screen
  - [x] 10.5 Verify share functionality
    - Share sheet presents with all options
    - Save to Photo Library works
    - Temporary files cleaned up

**Acceptance Criteria:**
- [x] Share sheet displays with video file
- [x] Save to Photo Library requests permission appropriately
- [x] Video can be shared via AirDrop and other apps
- [x] Temporary files are cleaned up after sharing

---

### Error Handling and Polish

#### Task Group 11: Error States and Edge Cases
**Dependencies:** Task Groups 1-10

- [x] 11.0 Complete Error Handling
  - [x] 11.1 Implement Core Data save failure handling
    - Catch save errors in ScriptDataService
    - Present alert with error message
    - Allow user to retry or dismiss
  - [x] 11.2 Implement recording failure handling
    - Catch AVAssetWriter errors
    - Present alert with error description
    - Option to retry recording
  - [x] 11.3 Implement permission denied alerts
    - Camera denied: alert with Settings button
    - Microphone denied: alert with Settings button
    - Photo Library denied: alert with Settings button
    - All alerts explain why permission is needed
  - [x] 11.4 Handle app lifecycle during recording
    - Verify recording stops on background
    - Video saves automatically
    - User can access saved video on return
  - [x] 11.5 Add camera unavailable placeholder
    - Detect when camera is unavailable (simulator, hardware issue)
    - Display centered message: "Camera not available"
    - Disable recording functionality
  - [x] 11.6 Verify all error states
    - Test each error scenario manually
    - Verify appropriate messages display
    - Confirm recovery paths work

**Acceptance Criteria:**
- [x] All error scenarios display informative alerts
- [x] Settings redirect works for permission issues
- [x] App handles backgrounding during recording gracefully
- [x] Camera unavailable state is handled cleanly

---

### Final Integration

#### Task Group 12: App Integration and Final Testing
**Dependencies:** Task Groups 1-11

- [x] 12.0 Complete Final Integration
  - [x] 12.1 Wire up complete navigation flow
    - Home -> Create Script -> Home
    - Home -> View Script -> Edit Script -> View Script
    - View Script -> Teleprompter Recording -> Share -> View Script
    - Delete Script -> Home
  - [x] 12.2 Verify data flow throughout app
    - Scripts update in list after create/edit
    - Deleted scripts disappear from list
    - Changes persist across app launches
  - [x] 12.3 Test on physical iOS device
    - Camera preview works
    - Recording captures video and audio
    - Share to Photo Library works
    - All permissions requested appropriately
  - [x] 12.4 Test complete user journeys
    - New user: create first script, record video, save to photos
    - Returning user: view existing script, edit, record
    - Script management: create multiple scripts, delete one
  - [x] 12.5 Performance verification
    - Smooth scrolling during recording
    - Responsive camera preview
    - No lag when adjusting scroll speed
  - [x] 12.6 Final cleanup
    - Remove any debug code
    - Verify no console warnings in production build
    - Confirm app icon and launch screen are set

**Acceptance Criteria:**
- All navigation flows work correctly
- Data persists and updates properly
- App performs smoothly on physical device
- All user journeys complete successfully
- No crashes or critical bugs

---

## Execution Order

Recommended implementation sequence:

1. **Project Setup** (Task Group 1)
   - Foundation for all subsequent work

2. **Data Layer** (Task Group 2)
   - Core Data model needed before UI can display scripts

3. **Script Management UI** (Task Groups 3, 4, 5)
   - Can be developed in parallel once data layer complete
   - Recommended order: Home Screen -> Edit Script -> View Script

4. **Camera and Recording Layer** (Task Groups 6, 7)
   - Independent of UI, can start after project setup
   - Camera Service first, then Recording Service

5. **Teleprompter UI** (Task Groups 8, 9)
   - Depends on both camera services and view script screen
   - Overlay component first, then full recording screen

6. **Sharing Integration** (Task Group 10)
   - Depends on recording screen completion

7. **Error Handling** (Task Group 11)
   - Best done after main features are working

8. **Final Integration** (Task Group 12)
   - End-to-end testing and polish

---

## Dependencies Diagram

```
Task Group 1 (Project Setup)
     |
     v
Task Group 2 (Core Data) -----> Task Group 6 (Camera Service)
     |                                    |
     v                                    v
Task Group 3 (Home Screen)        Task Group 7 (Recording Service)
     |                                    |
     v                                    |
Task Group 4 (Edit Script)               |
     |                                    |
     v                                    v
Task Group 5 (View Script) -------> Task Group 8 (Teleprompter Overlay)
                                          |
                                          v
                                   Task Group 9 (Recording Screen)
                                          |
                                          v
                                   Task Group 10 (Share Sheet)
                                          |
                                          v
                                   Task Group 11 (Error Handling)
                                          |
                                          v
                                   Task Group 12 (Final Integration)
```

---

## Notes

- **No automated testing**: Per spec, this MVP uses manual testing only
- **Physical device required**: Camera and recording features must be tested on real iOS device
- **Portrait only**: Orientation is locked, no landscape considerations needed
- **SF Symbols**: Use Apple's built-in icons throughout the app
- **iOS 15+**: Minimum deployment target for modern SwiftUI features like NavigationStack
