# Spec Requirements: Free Teleprompter

## Initial Description
A free iOS teleprompter app that allows users to create scripts, display them as scrolling text overlaid on the camera preview, and record videos with the teleprompter running.

## Requirements Discussion

### First Round Questions

**Q1:** For the home screen script list, should we show additional metadata (last modified date, word count, duration estimate) or keep it simple with just the script name?
**Answer:** User selected default - Show script name only, simple tap to navigate to View Script.

**Q2:** Should there be a maximum script length, or should scripts be completely open-ended?
**Answer:** User selected default - No limits, completely open-ended scripts.

**Q3:** When creating a new script, should we require a script name before saving, or auto-generate names like "Untitled Script 1"?
**Answer:** User selected default - Require a script name before saving (simple validation).

**Q4:** For the teleprompter overlay opacity, what level works best - fully opaque text background, semi-transparent, or just text with drop shadow over the camera preview?
**Answer:** User selected default - Use ~70% opacity for text background so camera preview remains visible behind the text.

**Q5:** For scroll speed control, should we use a simple slow/medium/fast toggle, or a more granular slider control?
**Answer:** User selected default - Use a slider with numeric display, reasonable range from slow to fast with medium as the default.

**Q6:** Should the camera default to front-facing (selfie mode) or rear-facing? Should users be able to switch during recording?
**Answer:** User selected default - Front camera is default (for selfie-style recording). Camera switching only available before recording starts.

**Q7:** Should the teleprompter have a pause/resume scroll feature, or should users manually drag to reposition if needed?
**Answer:** User selected default - No dedicated pause feature. User can manually drag to reposition text, and auto-scroll continues from the new position.

**Q8:** Is there anything you specifically want to exclude from this initial version (MVP)?
**Answer:** User selected defaults for MVP exclusions:
- No landscape mode (portrait only)
- No font size adjustment
- No script import/export functionality
- No iCloud sync

### Existing Code to Reference

No similar existing features identified for reference. This is a new iOS application.

### Follow-up Questions

**Follow-up 1:** Any preferences for icon libraries?
**Answer:** User confirmed: "Feel free to use any external icon library if you want to" - Can use SF Symbols (Apple's built-in icon library) or an external icon library as needed.

## Visual Assets

### Files Provided:
No visual assets provided.

### Visual Insights:
N/A - No mockups or wireframes were provided. Development will follow standard iOS design patterns and Human Interface Guidelines.

## Requirements Summary

### Functional Requirements

**Home Screen:**
- Display list of saved scripts showing script name only
- Tap script to navigate to View Script screen
- Option to create new script

**Script Management:**
- Create new scripts with required name field (validation before save)
- Edit existing scripts (name and body text)
- Delete scripts
- No character or word limits on script content

**Teleprompter View:**
- Camera preview as background (full screen)
- Scrolling script text overlay with ~70% opacity background
- Scroll speed control via slider with numeric display
- Manual drag to reposition text (auto-scroll continues from new position)
- Front camera as default
- Camera switch button (front/rear) - only available before recording starts

**Recording:**
- Record video with teleprompter overlay visible during recording
- Save recorded video to Photo Library
- Standard recording controls (start/stop)

### Technical Requirements

**Storage:**
- Core Data with SQLite (iOS built-in persistence)

**Required Permissions:**
- Camera access (for preview and recording)
- Microphone access (for audio in recordings)
- Photo Library access (for saving recorded videos)

**UI Framework:**
- SwiftUI recommended for modern iOS development
- Standard iOS components following Human Interface Guidelines

**Icons:**
- SF Symbols (Apple's built-in icon library) preferred
- External icon library permitted if needed

**Testing:**
- Manual testing only for MVP

### Scope Boundaries

**In Scope:**
- Script CRUD operations (Create, Read, Update, Delete)
- Home screen with script list
- Script editor screen
- Teleprompter view with camera preview
- Adjustable scroll speed
- Video recording with teleprompter
- Save videos to Photo Library
- Portrait orientation only

**Out of Scope (Future Enhancements):**
- Landscape mode support
- Font size adjustment
- Script import/export functionality
- iCloud sync across devices
- Script organization (folders, tags)
- Script sharing
- Video editing features
- Cloud backup
- Multiple teleprompter themes/styles

### Technical Considerations

**Platform:**
- iOS native application
- Minimum iOS version: TBD (recommend iOS 15+ for modern SwiftUI features)

**Architecture:**
- Standard iOS app architecture
- Core Data for local persistence
- AVFoundation for camera and recording functionality

**Performance:**
- Smooth scrolling required during recording
- Camera preview must remain responsive
- No noticeable lag when adjusting scroll speed
