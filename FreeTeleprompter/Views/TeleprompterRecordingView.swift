import SwiftUI
import AVFoundation

/// Full-screen teleprompter recording view that combines camera preview with text overlay
struct TeleprompterRecordingView: View {
    // MARK: - Properties

    let script: Script

    // MARK: - State

    @StateObject private var cameraService = CameraService()
    @State private var scrollOffset: CGFloat = 0
    @State private var scrollSpeed: Double = 5.0
    @State private var recordingState: RecordingState = .preRecording
    @State private var recordedVideoURL: URL?
    @State private var showingShareSheet = false
    @State private var showingError = false
    @State private var errorMessage = ""
    @State private var showRetryRecording = false

    @Environment(\.dismiss) private var dismiss

    // MARK: - Recording State

    enum RecordingState {
        case preRecording
        case recording
        case postRecording
    }

    // MARK: - Body

    var body: some View {
        ZStack {
            // Camera preview background (full screen)
            if cameraService.isCameraAvailable && cameraService.authorizationStatus == .authorized {
                CameraPreviewView(previewLayer: cameraService.previewLayer)
                    .ignoresSafeArea()
            } else {
                CameraUnavailableView(message: cameraService.errorMessage ?? "Camera not available")
                    .ignoresSafeArea()
            }

            // Teleprompter overlay (upper portion)
            TeleprompterOverlayView(
                scriptBody: script.body ?? "",
                scrollOffset: $scrollOffset,
                scrollSpeed: $scrollSpeed,
                isScrolling: recordingState == .recording
            )
            .ignoresSafeArea()

            // Controls overlay
            VStack {
                Spacer()

                // Scroll speed slider (at bottom) - visible during pre-recording and recording
                if recordingState != .postRecording {
                    scrollSpeedControl
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                }

                // Recording controls
                recordingControls
                    .padding(.bottom, 40)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(recordingState != .preRecording)
        .navigationBarItems(
            trailing: recordingState == .preRecording ? AnyView(cameraToggleButton) : AnyView(EmptyView())
        )
        .navigationTitle("Recording")
        .onAppear {
            cameraService.startSession()

            // Check camera permission status on appear
            if cameraService.authorizationStatus == .denied {
                errorMessage = "Camera access is required to record video. Please enable camera access in Settings to use the teleprompter."
                showRetryRecording = false
                showingError = true
            }
        }
        .onDisappear {
            if recordingState == .recording {
                cameraService.stopRecording()
            }
            cameraService.stopSession()
        }
        .alert("Error", isPresented: $showingError) {
            Button("OK", role: .cancel) {
                showRetryRecording = false
            }

            if cameraService.authorizationStatus == .denied {
                Button("Open Settings") {
                    cameraService.openSettings()
                }
            } else if cameraService.microphoneAuthorizationStatus == .denied {
                Button("Open Settings") {
                    cameraService.openSettings()
                }
            } else if showRetryRecording {
                Button("Retry") {
                    startRecording()
                }
            }
        } message: {
            Text(errorMessage)
        }
        .sheet(isPresented: $showingShareSheet) {
            if let videoURL = recordedVideoURL {
                ShareSheetView(activityItems: [videoURL]) { completed in
                    // Handle share completion
                    handleShareSheetDismissal()
                }
            }
        }
    }

    // MARK: - Scroll Speed Control

    private var scrollSpeedControl: some View {
        HStack(spacing: 16) {
            Image(systemName: "hare")
                .foregroundStyle(.white)
                .font(.title3)

            Slider(value: $scrollSpeed, in: 1...10, step: 1)
                .tint(.white)

            Text("\(Int(scrollSpeed))")
                .foregroundStyle(.white)
                .font(.headline)
                .frame(minWidth: 30)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.black.opacity(0.7))
        )
    }

    // MARK: - Camera Toggle Button

    private var cameraToggleButton: some View {
        Button {
            cameraService.switchCamera()
        } label: {
            Image(systemName: "camera.rotate")
                .font(.title2)
                .foregroundStyle(.white)
        }
        .disabled(!cameraService.isCameraAvailable || !cameraService.isSessionRunning)
    }

    // MARK: - Recording Controls

    @ViewBuilder
    private var recordingControls: some View {
        switch recordingState {
        case .preRecording:
            recordButton
        case .recording:
            stopButton
        case .postRecording:
            doneButton
        }
    }

    private var recordButton: some View {
        Button {
            startRecording()
        } label: {
            ZStack {
                Circle()
                    .fill(.red)
                    .frame(width: 70, height: 70)

                Image(systemName: "record.circle.fill")
                    .font(.system(size: 50))
                    .foregroundStyle(.white)
            }
        }
        .disabled(!cameraService.isSessionRunning)
        .accessibilityLabel("Start Recording")
    }

    private var stopButton: some View {
        Button {
            stopRecording()
        } label: {
            ZStack {
                Circle()
                    .fill(.red)
                    .frame(width: 70, height: 70)

                RoundedRectangle(cornerRadius: 4)
                    .fill(.white)
                    .frame(width: 30, height: 30)
            }
        }
        .accessibilityLabel("Stop Recording")
    }

    private var doneButton: some View {
        Button {
            presentShareSheet()
        } label: {
            Text("Done")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 40)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.blue)
                )
        }
        .accessibilityLabel("Done - Share Video")
    }

    // MARK: - Recording Actions

    private func startRecording() {
        cameraService.startRecording { result in
            switch result {
            case .success(let url):
                recordedVideoURL = url
                recordingState = .postRecording
                showRetryRecording = false

            case .failure(let error):
                recordingState = .preRecording

                // Determine if error is permission-related or recording failure
                if let cameraError = error as? CameraServiceError {
                    switch cameraError {
                    case .microphonePermissionDenied:
                        errorMessage = "Microphone access is required to record audio with your video. Please enable microphone access in Settings."
                        showRetryRecording = false
                    case .permissionDenied:
                        errorMessage = "Camera access is required to record video. Please enable camera access in Settings."
                        showRetryRecording = false
                    default:
                        errorMessage = "Recording failed: \(error.localizedDescription)"
                        showRetryRecording = true
                    }
                } else {
                    errorMessage = "Recording failed: \(error.localizedDescription)"
                    showRetryRecording = true
                }

                showingError = true
            }
        }

        recordingState = .recording
        scrollOffset = 0 // Reset scroll position when recording starts
    }

    private func stopRecording() {
        cameraService.stopRecording()
        // The completion handler from startRecording will be called
    }

    private func presentShareSheet() {
        showingShareSheet = true
    }

    private func handleShareSheetDismissal() {
        // Clean up the temporary video file
        if let url = recordedVideoURL {
            cameraService.cleanupRecording(at: url)
        }

        // Dismiss the recording view and return to previous screen
        dismiss()
    }
}
// MARK: - Preview

#Preview {
    let context = PersistenceController.preview.container.viewContext

    // Create a sample script
    let script = Script(context: context)
    script.id = UUID()
    script.name = "Sample Script"
    script.body = """
    Hello and welcome to this teleprompter test. This is a sample script that demonstrates how the teleprompter overlay works.

    The text should scroll smoothly from bottom to top as you record your video. You can adjust the speed using the slider at the bottom of the screen.

    You can also drag the text up or down to reposition it manually, and the auto-scroll will continue from the new position.

    This is perfect for content creators who want to deliver their lines naturally without memorization.
    """
    script.createdAt = Date()
    script.updatedAt = Date()

    if #available(iOS 16.0, *) {
        return NavigationStack {
            TeleprompterRecordingView(script: script)
                .environment(\.managedObjectContext, context)
        }
    } else {
        return NavigationView {
            TeleprompterRecordingView(script: script)
                .environment(\.managedObjectContext, context)
        }
    }
}
