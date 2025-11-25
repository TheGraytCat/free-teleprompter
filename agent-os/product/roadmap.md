# Product Roadmap

## Phase 1: MVP

1. [ ] Script Data Model — Define SwiftData model for Script entity with name and body properties, including basic CRUD operations `XS`
2. [ ] Home Screen — Display list of saved scripts with navigation to view/edit; show placeholder with create button when no scripts exist `S`
3. [ ] Edit Script Screen — Create and edit scripts with large, readable text in a scrollable editor; include Save and Cancel buttons with proper navigation `S`
4. [ ] View Script Screen — Display script content in large, scrollable text format with navigation to recording and edit screens; include delete button with confirmation modal `S`
5. [ ] Camera Preview — Implement camera capture session with live preview, front camera default, and camera switching capability; handle camera and microphone permission requests `M`
6. [ ] Teleprompter Overlay — Display script text as scrollable overlay on camera preview with configurable scroll speed control (in-memory, resets on screen exit) `M`
7. [ ] Video Recording — Implement video recording with start/stop functionality, capturing both video and audio while teleprompter continues scrolling `M`
8. [ ] Manual Scroll Control — Allow touch-based scroll position adjustment during recording without interrupting the recording session `S`
9. [ ] Recording Completion Flow — Show Done button after stopping recording; present iOS share sheet for sharing via AirDrop, saving to Files, or deleting the recording `S`

## Phase 2: Future Enhancements (Placeholder)

Potential improvements to consider after MVP launch based on user feedback:

- [ ] Script organization (folders or tags)
- [ ] Scroll speed presets
- [ ] Mirror mode for external teleprompter setups
- [ ] Font size adjustment
- [ ] Landscape orientation support
- [ ] iPad support

> Notes
> - Order items by technical dependencies and product architecture
> - Each item should represent an end-to-end functional and testable feature
> - Phase 2 items are placeholders only - prioritize based on actual user feedback post-launch
> - MVP focus: deliver a working, free teleprompter that solves the core problem
