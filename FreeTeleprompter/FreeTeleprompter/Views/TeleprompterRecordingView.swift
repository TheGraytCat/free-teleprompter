//
//  TeleprompterRecordingView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI
import CoreData
import Photos

/// Full-featured teleprompter recording screen with camera preview, overlay, and controls
struct TeleprompterRecordingView: View {
    // MARK: - Properties

    let script: Script

    // MARK: - Services

    @StateObject private var cameraService = CameraService()

    // MARK: - Recording State

    @State private var recordingState: RecordingState = .preRecording
    @State private var recordedVideoURL: URL?
    @State private var showShareSheet = false

    // MARK: - Teleprompter State

    @State private var scrollOffset: CGFloat = 0
    @State private var scrollSpeed: Double = 5.0
    @State private var isScrolling = false

    // MARK: - Alert State

    @State private var showPermissionAlert = false
    @State private var showMicrophoneAlert = false
    @State private var showPhotoLibraryAlert = false
    @State private var showErrorAlert = false
    @State private var errorMessage = ""

    // MARK: - Loading State

    @State private var isPreparingShare = false
    @State private var isSavingVideo = false

    // MARK: - Navigation State

    @Environment(\.dismiss) private var dismiss

    // MARK: - Body

    var body: some View {
        ZStack {
            // Layer 1: Camera preview as background
            cameraPreviewLayer

            // Layer 2: Teleprompter overlay
            TeleprompterOverlayView(
                scriptBody: script.body ?? "",
                scrollOffset: $scrollOffset,
                scrollSpeed: $scrollSpeed,
                isScrolling: isScrolling
            )

            // Layer 3: Controls
            VStack {
                Spacer()

                // Scroll speed slider (visible in pre-recording and recording states)
                if recordingState != .postRecording {
                    scrollSpeedControl
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                }

                // Control buttons based on state
                controlButtons
                    .padding(.bottom, 50)
            }

            // Layer 4: Loading overlay
            if isPreparingShare || isSavingVideo {
                loadingOverlay
            }
        }
        .ignoresSafeArea()
        .navigationTitle("Teleprompter")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await setupCamera()
        }
        .onDisappear {
            cameraService.stopSession()
        }
        .alert("Camera Permission Required", isPresented: $showPermissionAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Open Settings") {
                cameraService.openSettings()
            }
        } message: {
            Text("FreeTeleprompter needs camera access to show preview while recording. Please grant permission in Settings.")
        }
        .alert("Microphone Permission Required", isPresented: $showMicrophoneAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Open Settings") {
                cameraService.openSettings()
            }
        } message: {
            Text("FreeTeleprompter needs microphone access to record audio with your video. Please grant permission in Settings.")
        }
        .alert("Photo Library Permission Required", isPresented: $showPhotoLibraryAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Open Settings") {
                PhotoLibraryService.shared.openSettings()
            }
        } message: {
            Text("FreeTeleprompter needs permission to save videos to your Photo Library. Please grant permission in Settings.")
        }
        .alert("Error", isPresented: $showErrorAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
        .sheet(isPresented: $showShareSheet) {
            handleShareSheetDismiss()
        } content: {
            if let url = recordedVideoURL {
                ShareSheetView(videoURL: url) { completed, activityType in
                    handleShareCompletion(completed: completed, activityType: activityType)
                }
            }
        }
    }

    // MARK: - Camera Preview Layer

    @ViewBuilder
    private var cameraPreviewLayer: some View {
        if cameraService.isCameraAvailable && cameraService.isAuthorized {
            CameraPreviewView(cameraService: cameraService)
        } else if !cameraService.isCameraAvailable {
            CameraUnavailablePlaceholder()
        } else {
            Color.black
        }
    }

    // MARK: - Scroll Speed Control

    private var scrollSpeedControl: some View {
        HStack(spacing: 16) {
            Image(systemName: "speedometer")
                .font(.system(size: 20))
                .foregroundColor(.white)

            Slider(value: $scrollSpeed, in: 1...10, step: 1)
                .tint(.white)

            Text("\(Int(scrollSpeed))")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .frame(minWidth: 30)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 20)
        .background(Color.black.opacity(0.6))
        .cornerRadius(12)
    }

    // MARK: - Control Buttons

    @ViewBuilder
    private var controlButtons: some View {
        switch recordingState {
        case .preRecording:
            preRecordingControls
        case .recording:
            recordingControls
        case .postRecording:
            postRecordingControls
        }
    }

    // MARK: - Pre-Recording Controls

    private var preRecordingControls: some View {
        HStack(spacing: 40) {
            // Camera toggle button
            if cameraService.isCameraAvailable && cameraService.isAuthorized {
                Button(action: {
                    Task {
                        try? await cameraService.toggleCamera()
                    }
                }) {
                    Image(systemName: "camera.rotate.fill")
                        .font(.system(size: 30))
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Color.black.opacity(0.6))
                        .clipShape(Circle())
                }
            }

            // Record button
            Button(action: {
                Task {
                    await startRecording()
                }
            }) {
                Image(systemName: "record.circle.fill")
                    .font(.system(size: 70))
                    .foregroundColor(.red)
            }
        }
    }

    // MARK: - Recording Controls

    private var recordingControls: some View {
        Button(action: {
            Task {
                await stopRecording()
            }
        }) {
            Image(systemName: "stop.fill")
                .font(.system(size: 35))
                .foregroundColor(.white)
                .frame(width: 70, height: 70)
                .background(Color.red)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    // MARK: - Post-Recording Controls

    private var postRecordingControls: some View {
        Button(action: {
            prepareAndShowShareSheet()
        }) {
            HStack(spacing: 12) {
                Image(systemName: "square.and.arrow.up")
                    .font(.system(size: 20))
                Text("Share Video")
                    .font(.system(size: 18, weight: .semibold))
            }
            .foregroundColor(.white)
            .padding(.vertical, 16)
            .padding(.horizontal, 32)
            .background(Color.blue)
            .cornerRadius(12)
        }
        .disabled(isPreparingShare)
    }

    // MARK: - Loading Overlay

    private var loadingOverlay: some View {
        ZStack {
            Color.black.opacity(0.7)
                .ignoresSafeArea()

            VStack(spacing: 20) {
                ProgressView()
                    .scaleEffect(1.5)
                    .tint(.white)

                Text(isSavingVideo ? "Saving video..." : "Preparing video...")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.white)
            }
            .padding(40)
            .background(Color.black.opacity(0.8))
            .cornerRadius(16)
        }
    }

    // MARK: - Camera Setup

    private func setupCamera() async {
        cameraService.checkAuthorizationStatus()

        if !cameraService.isAuthorized {
            let granted = await cameraService.requestCameraPermission()
            if !granted {
                showPermissionAlert = true
                return
            }
        }

        // Check microphone permission for recording
        cameraService.checkMicrophoneAuthorizationStatus()
        if !cameraService.isMicrophoneAuthorized {
            let granted = await cameraService.requestMicrophonePermission()
            if !granted {
                showMicrophoneAlert = true
            }
        }

        do {
            try await cameraService.configureSession()
            cameraService.startSession()
        } catch {
            errorMessage = error.localizedDescription
            showErrorAlert = true
        }
    }

    // MARK: - Share Preparation

    private func prepareAndShowShareSheet() {
        guard recordedVideoURL != nil else { return }

        isPreparingShare = true

        // Give the UI a moment to show the loading indicator, then present share sheet
        // The delay allows iOS to prepare the video thumbnail in the background
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            isPreparingShare = false
            showShareSheet = true
        }
    }

    // MARK: - Recording Functions

    private func startRecording() async {
        do {
            try await cameraService.startRecording()
            recordingState = .recording
            isScrolling = true
        } catch {
            errorMessage = error.localizedDescription
            showErrorAlert = true
        }
    }

    private func stopRecording() async {
        do {
            let url = try await cameraService.stopRecording()
            recordedVideoURL = url
            recordingState = .postRecording
            isScrolling = false
        } catch {
            errorMessage = error.localizedDescription
            showErrorAlert = true
            recordingState = .preRecording
            isScrolling = false
        }
    }

    // MARK: - Share Sheet Handling

    private func handleShareCompletion(completed: Bool, activityType: UIActivity.ActivityType?) {
        guard let videoURL = recordedVideoURL else { return }

        Task { @MainActor in
            // Handle Save to Photo Library activity
            if let activityType = activityType, activityType == .saveToCameraRoll {
                isSavingVideo = true
                do {
                    try await PhotoLibraryService.shared.saveVideo(at: videoURL)
                } catch {
                    if case PhotoLibraryError.permissionDenied = error {
                        showPhotoLibraryAlert = true
                    } else {
                        errorMessage = error.localizedDescription
                        showErrorAlert = true
                    }
                }
                isSavingVideo = false
            }

            // Always cleanup temporary file after share completes or cancels
            cameraService.deleteTemporaryFile(at: videoURL)
            recordedVideoURL = nil
        }
    }

    private func handleShareSheetDismiss() {
        // Clean up and navigate back if share sheet was dismissed
        if let videoURL = recordedVideoURL {
            cameraService.deleteTemporaryFile(at: videoURL)
            recordedVideoURL = nil
        }

        // Reset recording state
        recordingState = .preRecording

        // Navigate back to previous screen
        dismiss()
    }
}

// MARK: - Recording State Enum

private enum RecordingState {
    case preRecording
    case recording
    case postRecording
}

// MARK: - Preview

#Preview {
    let context = PersistenceController.preview.container.viewContext
    let script = Script(context: context)
    script.id = UUID()
    script.name = "Preview Script"
    script.body = """
    Welcome to Free Teleprompter!

    This is a sample script to demonstrate the teleprompter functionality.

    The text will scroll smoothly from bottom to top as you record your video.

    You can adjust the scroll speed using the slider at the bottom of the screen.

    The teleprompter overlay appears only on your screen during recording.

    It is NOT burned into the recorded video, so your viewers won't see it.

    Happy recording!
    """
    script.createdAt = Date()
    script.updatedAt = Date()

    return NavigationView {
        TeleprompterRecordingView(script: script)
    }
}
