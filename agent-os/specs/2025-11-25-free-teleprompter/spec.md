# Specification: Free Teleprompter iOS App

## Goal
Build a free iOS teleprompter app that enables users to create and manage scripts, display them as scrolling text overlaid on a camera preview, and record videos while reading from the teleprompter.

## User Stories
- As a content creator, I want to read my script while recording video so that I can deliver my lines naturally without memorization
- As a user, I want to save multiple scripts so that I can reuse them for different recording sessions
- As a user, I want to adjust scroll speed during recording so that I can match my natural speaking pace

## Specific Requirements

**Home Screen - Script List**
- Display a List view of all saved scripts ordered by most recently modified
- Each row shows only the script name (no metadata)
- Tapping a script row navigates to the View Script screen
- Navigation bar includes a "+" button to create new script
- Empty state shows centered placeholder text and "Create Script" button when no scripts exist

**Script Data Model**
- Script entity with `id` (UUID), `name` (String, required), `body` (String), `createdAt` (Date), `updatedAt` (Date)
- Name field is required and must be non-empty for save validation
- Body field has no character or word limits
- Use Core Data with SQLite backend for persistence

**View Script Screen**
- Display script body in large, readable font (minimum 24pt) in a scrollable view
- Navigation bar shows script name as title
- "Record" button prominently displayed to start teleprompter/recording
- "Edit" button in navigation bar to modify script
- "Delete" button triggers confirmation alert before deletion
- After deletion, navigate back to Home screen

**Edit Script Screen**
- Reusable screen for both creating new scripts and editing existing ones
- Text field for script name at top with placeholder "Script Name"
- Large text editor for script body with placeholder "Enter your script..."
- Navigation bar with "Cancel" (dismiss without saving) and "Save" buttons
- Save button disabled until name field is non-empty
- On save, validate name exists, persist to Core Data, and navigate back

**Teleprompter Recording Screen**
- Full-screen camera preview as background using AVFoundation
- Script text overlay in upper portion (~40% of screen height) with semi-transparent black background (~70% opacity)
- Text displayed in large white font, auto-scrolling from bottom to top
- Scroll speed slider at bottom with numeric value display (range 1-10, default 5)
- Scroll speed setting is ephemeral - resets to default when leaving screen
- Camera toggle button (front/rear) visible only before recording starts
- Front camera selected by default for selfie-style recording

**Recording Controls and Flow**
- Red circular "Record" button centered at bottom of screen
- When recording starts: button changes to red square "Stop" button, camera toggle hides, text begins auto-scrolling
- User can drag/swipe on text overlay to manually reposition; auto-scroll continues from new position
- When recording stops: "Done" button appears, Stop button hides
- Done button presents iOS share sheet with options: delete video, AirDrop, save to Photo Library, share to other apps

**Camera and Video Recording**
- Use AVCaptureSession with AVCaptureVideoDataOutput and AVCaptureAudioDataOutput
- Record video at device's native resolution with AAC audio
- Teleprompter overlay is NOT burned into recorded video (only visible to user during recording)
- Video saved as .mov file to temporary directory before share sheet
- Clean up temporary video files after sharing/deletion

**Permission Handling**
- Request camera permission on first launch of Recording screen with clear explanation
- Request microphone permission before first recording attempt
- Request Photo Library write permission when user chooses to save video
- Show alert with "Open Settings" option if any permission is denied
- Gracefully handle permission denial with informative messaging

**Error States and Edge Cases**
- Empty script body: allow recording but show warning that script is empty
- Camera unavailable (simulator): show placeholder with message "Camera not available"
- Recording fails: show alert with error message and option to retry
- Storage full: show alert when Core Data save fails
- App backgrounded during recording: stop recording automatically and save video

## Visual Design

No visual assets provided. Follow iOS Human Interface Guidelines:
- Use system fonts (San Francisco) with Dynamic Type support
- Standard iOS navigation patterns with NavigationStack
- System colors for buttons and interactive elements
- SF Symbols for all icons (plus.circle, record.circle, stop.circle, camera.rotate, etc.)
- Portrait orientation only - lock orientation in project settings

## Existing Code to Leverage

No existing codebase to reference. This is a greenfield iOS project.

**Recommended Apple Frameworks:**
- SwiftUI for all UI components and navigation
- Core Data with NSPersistentContainer for script storage
- AVFoundation (AVCaptureSession, AVAssetWriter) for camera and recording
- PhotosUI for Photo Library integration
- UIActivityViewController wrapped for SwiftUI share sheet

## Out of Scope
- Landscape orientation support
- Font size adjustment or customization
- Script import/export functionality
- iCloud sync across devices
- Script organization features (folders, tags, search)
- Video editing or trimming features
- Multiple teleprompter themes or color schemes
- Cloud backup functionality
- Burning teleprompter text into recorded video
- Unit tests or UI tests (manual testing only for MVP)
