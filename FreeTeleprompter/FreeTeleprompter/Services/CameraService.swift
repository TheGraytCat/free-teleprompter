//
//  CameraService.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import AVFoundation
import UIKit

/// Service class for managing camera capture session and preview
@MainActor
class CameraService: NSObject, ObservableObject {
    // MARK: - Published Properties

    @Published var isAuthorized = false
    @Published var isCameraAvailable = true
    @Published var currentCameraPosition: AVCaptureDevice.Position = .front
    @Published var error: CameraError?
    @Published var isRecording = false
    @Published var isMicrophoneAuthorized = false

    // MARK: - Private Properties

    private let captureSession = AVCaptureSession()
    private var videoInput: AVCaptureDeviceInput?
    private var audioInput: AVCaptureDeviceInput?
    private var previewLayer: AVCaptureVideoPreviewLayer?

    // Recording properties
    private var videoDataOutput: AVCaptureVideoDataOutput?
    private var audioDataOutput: AVCaptureAudioDataOutput?
    private var assetWriter: AVAssetWriter?
    private var videoWriterInput: AVAssetWriterInput?
    private var audioWriterInput: AVAssetWriterInput?
    private var recordingStartTime: CMTime?
    private var currentRecordingURL: URL?
    private var isWritingStarted = false
    private var backgroundObserver: NSObjectProtocol?

    // MARK: - Computed Properties

    var session: AVCaptureSession {
        captureSession
    }

    // MARK: - Initialization

    override init() {
        super.init()
        checkCameraAvailability()
        setupBackgroundObserver()
    }

    deinit {
        if let observer = backgroundObserver {
            NotificationCenter.default.removeObserver(observer)
        }
    }

    // MARK: - Camera Availability

    /// Checks if camera hardware is available (detects simulator environment)
    private func checkCameraAvailability() {
        #if targetEnvironment(simulator)
        isCameraAvailable = false
        #else
        isCameraAvailable = UIImagePickerController.isSourceTypeAvailable(.camera)
        #endif
    }

    // MARK: - Permission Handling

    /// Checks the current camera authorization status
    func checkAuthorizationStatus() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            isAuthorized = true
        case .notDetermined, .denied, .restricted:
            isAuthorized = false
        @unknown default:
            isAuthorized = false
        }
    }

    /// Requests camera permission from the user
    func requestCameraPermission() async -> Bool {
        guard isCameraAvailable else {
            error = .cameraUnavailable
            return false
        }

        let status = AVCaptureDevice.authorizationStatus(for: .video)

        switch status {
        case .authorized:
            isAuthorized = true
            return true

        case .notDetermined:
            let granted = await AVCaptureDevice.requestAccess(for: .video)
            isAuthorized = granted
            if !granted {
                error = .permissionDenied
            }
            return granted

        case .denied, .restricted:
            isAuthorized = false
            error = .permissionDenied
            return false

        @unknown default:
            isAuthorized = false
            error = .permissionDenied
            return false
        }
    }

    /// Opens the Settings app so user can grant camera permission
    func openSettings() {
        guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
            return
        }

        if UIApplication.shared.canOpenURL(settingsUrl) {
            UIApplication.shared.open(settingsUrl)
        }
    }

    // MARK: - Microphone Permission Handling

    /// Checks the current microphone authorization status
    func checkMicrophoneAuthorizationStatus() {
        switch AVCaptureDevice.authorizationStatus(for: .audio) {
        case .authorized:
            isMicrophoneAuthorized = true
        case .notDetermined, .denied, .restricted:
            isMicrophoneAuthorized = false
        @unknown default:
            isMicrophoneAuthorized = false
        }
    }

    /// Requests microphone permission from the user
    func requestMicrophonePermission() async -> Bool {
        let status = AVCaptureDevice.authorizationStatus(for: .audio)

        switch status {
        case .authorized:
            isMicrophoneAuthorized = true
            return true

        case .notDetermined:
            let granted = await AVCaptureDevice.requestAccess(for: .audio)
            isMicrophoneAuthorized = granted
            if !granted {
                error = .microphonePermissionDenied
            }
            return granted

        case .denied, .restricted:
            isMicrophoneAuthorized = false
            error = .microphonePermissionDenied
            return false

        @unknown default:
            isMicrophoneAuthorized = false
            error = .microphonePermissionDenied
            return false
        }
    }

    // MARK: - Session Configuration

    /// Configures the AVCaptureSession with camera input for preview and recording
    func configureSession() async throws {
        guard isCameraAvailable else {
            throw CameraError.cameraUnavailable
        }

        guard isAuthorized else {
            throw CameraError.permissionDenied
        }

        captureSession.beginConfiguration()

        // Set session preset for high quality video
        if captureSession.canSetSessionPreset(.high) {
            captureSession.sessionPreset = .high
        }

        // Add video input from the specified camera position
        try addVideoInput(for: currentCameraPosition)

        // Add audio input if microphone is authorized
        if isMicrophoneAuthorized {
            try? addAudioInput()
        }

        // Add video data output for recording
        addVideoDataOutput()

        // Add audio data output for recording
        addAudioDataOutput()

        captureSession.commitConfiguration()
    }

    /// Adds audio input from the default microphone
    private func addAudioInput() throws {
        // Remove existing audio input if present
        if let existingInput = audioInput {
            captureSession.removeInput(existingInput)
            audioInput = nil
        }

        // Get default audio device
        guard let microphone = AVCaptureDevice.default(for: .audio) else {
            throw CameraError.microphoneNotFound
        }

        // Create input from microphone
        let input = try AVCaptureDeviceInput(device: microphone)

        // Add input to session
        guard captureSession.canAddInput(input) else {
            throw CameraError.cannotAddInput
        }

        captureSession.addInput(input)
        audioInput = input
    }

    /// Adds video data output for recording
    private func addVideoDataOutput() {
        let output = AVCaptureVideoDataOutput()
        output.videoSettings = [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA]
        output.alwaysDiscardsLateVideoFrames = true

        let queue = DispatchQueue(label: "com.freeteleprompter.videoqueue")
        output.setSampleBufferDelegate(self, queue: queue)

        if captureSession.canAddOutput(output) {
            captureSession.addOutput(output)
            videoDataOutput = output
        }
    }

    /// Adds audio data output for recording
    private func addAudioDataOutput() {
        let output = AVCaptureAudioDataOutput()

        let queue = DispatchQueue(label: "com.freeteleprompter.audioqueue")
        output.setSampleBufferDelegate(self, queue: queue)

        if captureSession.canAddOutput(output) {
            captureSession.addOutput(output)
            audioDataOutput = output
        }
    }

    /// Adds video input from the specified camera position
    private func addVideoInput(for position: AVCaptureDevice.Position) throws {
        // Remove existing video input if present
        if let existingInput = videoInput {
            captureSession.removeInput(existingInput)
            videoInput = nil
        }

        // Get camera device for the specified position
        guard let camera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: position) else {
            throw CameraError.cameraNotFound
        }

        // Create input from camera device
        let input = try AVCaptureDeviceInput(device: camera)

        // Add input to session
        guard captureSession.canAddInput(input) else {
            throw CameraError.cannotAddInput
        }

        captureSession.addInput(input)
        videoInput = input
    }

    /// Starts the capture session on a background queue
    func startSession() {
        guard !captureSession.isRunning else { return }

        Task.detached(priority: .userInitiated) { [weak self] in
            self?.captureSession.startRunning()
        }
    }

    /// Stops the capture session
    func stopSession() {
        guard captureSession.isRunning else { return }

        Task.detached(priority: .userInitiated) { [weak self] in
            self?.captureSession.stopRunning()
        }
    }

    // MARK: - Camera Switching

    /// Toggles between front and rear cameras
    func toggleCamera() async throws {
        guard isCameraAvailable else {
            throw CameraError.cameraUnavailable
        }

        let newPosition: AVCaptureDevice.Position = currentCameraPosition == .front ? .back : .front

        captureSession.beginConfiguration()

        do {
            try addVideoInput(for: newPosition)
            currentCameraPosition = newPosition
            captureSession.commitConfiguration()
        } catch {
            captureSession.commitConfiguration()
            throw error
        }
    }

    // MARK: - Preview Layer

    /// Creates and returns a configured AVCaptureVideoPreviewLayer
    func createPreviewLayer() -> AVCaptureVideoPreviewLayer {
        let layer = AVCaptureVideoPreviewLayer(session: captureSession)
        layer.videoGravity = .resizeAspectFill
        previewLayer = layer
        return layer
    }

    // MARK: - Recording Management

    /// Starts video recording
    func startRecording() async throws {
        guard !isRecording else { return }
        guard isMicrophoneAuthorized else {
            throw CameraError.microphonePermissionDenied
        }

        // Generate unique temporary file URL
        let outputURL = generateTemporaryFileURL()
        currentRecordingURL = outputURL

        // Setup AVAssetWriter
        try setupAssetWriter(outputURL: outputURL)

        // Reset recording state
        recordingStartTime = nil
        isWritingStarted = false

        await MainActor.run {
            isRecording = true
        }
    }

    /// Stops video recording
    func stopRecording() async throws -> URL {
        guard isRecording else {
            throw CameraError.notRecording
        }

        await MainActor.run {
            isRecording = false
        }

        return try await withCheckedThrowingContinuation { continuation in
            guard let writer = assetWriter else {
                continuation.resume(throwing: CameraError.recordingFailed)
                return
            }

            // Mark inputs as finished
            videoWriterInput?.markAsFinished()
            audioWriterInput?.markAsFinished()

            // Finish writing
            writer.finishWriting {
                if writer.status == .completed, let url = self.currentRecordingURL {
                    continuation.resume(returning: url)
                } else {
                    let error = writer.error ?? CameraError.recordingFailed
                    continuation.resume(throwing: error)
                }

                // Clean up writer resources
                self.assetWriter = nil
                self.videoWriterInput = nil
                self.audioWriterInput = nil
                self.recordingStartTime = nil
                self.isWritingStarted = false
            }
        }
    }

    /// Generates a unique temporary file URL for recording
    private func generateTemporaryFileURL() -> URL {
        let temporaryDirectory = FileManager.default.temporaryDirectory
        let fileName = "recording_\(UUID().uuidString).mov"
        return temporaryDirectory.appendingPathComponent(fileName)
    }

    /// Sets up AVAssetWriter for recording
    private func setupAssetWriter(outputURL: URL) throws {
        // Remove existing file if present
        if FileManager.default.fileExists(atPath: outputURL.path) {
            try? FileManager.default.removeItem(at: outputURL)
        }

        // Create asset writer
        let writer = try AVAssetWriter(outputURL: outputURL, fileType: .mov)

        // Get device resolution for video
        guard let videoDevice = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: currentCameraPosition) else {
            throw CameraError.cameraNotFound
        }

        let dimensions = CMVideoFormatDescriptionGetDimensions(videoDevice.activeFormat.formatDescription)
        let width = Int(dimensions.width)
        let height = Int(dimensions.height)

        // Configure video writer input
        let videoSettings: [String: Any] = [
            AVVideoCodecKey: AVVideoCodecType.h264,
            AVVideoWidthKey: width,
            AVVideoHeightKey: height,
            AVVideoCompressionPropertiesKey: [
                AVVideoAverageBitRateKey: width * height * 3,
                AVVideoMaxKeyFrameIntervalKey: 30
            ]
        ]

        let videoInput = AVAssetWriterInput(mediaType: .video, outputSettings: videoSettings)
        videoInput.expectsMediaDataInRealTime = true

        // Configure video transform based on camera position
        if currentCameraPosition == .front {
            videoInput.transform = CGAffineTransform(scaleX: -1, y: 1).rotated(by: .pi / 2)
        } else {
            videoInput.transform = CGAffineTransform(rotationAngle: .pi / 2)
        }

        guard writer.canAdd(videoInput) else {
            throw CameraError.cannotAddInput
        }
        writer.add(videoInput)
        videoWriterInput = videoInput

        // Configure audio writer input with AAC encoding
        let audioSettings: [String: Any] = [
            AVFormatIDKey: kAudioFormatMPEG4AAC,
            AVNumberOfChannelsKey: 1,
            AVSampleRateKey: 44100.0,
            AVEncoderBitRateKey: 64000
        ]

        let audioInput = AVAssetWriterInput(mediaType: .audio, outputSettings: audioSettings)
        audioInput.expectsMediaDataInRealTime = true

        guard writer.canAdd(audioInput) else {
            throw CameraError.cannotAddInput
        }
        writer.add(audioInput)
        audioWriterInput = audioInput

        assetWriter = writer
    }

    /// Deletes the temporary video file
    func deleteTemporaryFile(at url: URL) {
        if FileManager.default.fileExists(atPath: url.path) {
            try? FileManager.default.removeItem(at: url)
        }
    }

    /// Deletes the current recording if exists
    func deleteCurrentRecording() {
        if let url = currentRecordingURL {
            deleteTemporaryFile(at: url)
            currentRecordingURL = nil
        }
    }

    // MARK: - Background Handling

    /// Sets up observer for app backgrounding
    private func setupBackgroundObserver() {
        backgroundObserver = NotificationCenter.default.addObserver(
            forName: UIApplication.willResignActiveNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self = self, self.isRecording else { return }

                // Stop recording when app goes to background
                do {
                    _ = try await self.stopRecording()
                } catch {
                    // Silently handle error when app backgrounds during recording
                }
            }
        }
    }
}

// MARK: - AVCaptureVideoDataOutputSampleBufferDelegate, AVCaptureAudioDataOutputSampleBufferDelegate

extension CameraService: AVCaptureVideoDataOutputSampleBufferDelegate, AVCaptureAudioDataOutputSampleBufferDelegate {
    nonisolated func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard CMSampleBufferDataIsReady(sampleBuffer) else { return }

        Task { @MainActor in
            guard self.isRecording, let writer = self.assetWriter else { return }

            // Start writing session on first frame
            if !self.isWritingStarted {
                if writer.status == .unknown {
                    let startTime = CMSampleBufferGetPresentationTimeStamp(sampleBuffer)
                    writer.startWriting()
                    writer.startSession(atSourceTime: startTime)
                    self.recordingStartTime = startTime
                    self.isWritingStarted = true
                }
            }

            // Write video samples
            if output == self.videoDataOutput {
                if let videoInput = self.videoWriterInput, videoInput.isReadyForMoreMediaData {
                    videoInput.append(sampleBuffer)
                }
            }

            // Write audio samples
            if output == self.audioDataOutput {
                if let audioInput = self.audioWriterInput, audioInput.isReadyForMoreMediaData {
                    audioInput.append(sampleBuffer)
                }
            }
        }
    }
}

// MARK: - Error Types

enum CameraError: LocalizedError {
    case cameraUnavailable
    case permissionDenied
    case cameraNotFound
    case cannotAddInput
    case configurationFailed
    case microphoneNotFound
    case microphonePermissionDenied
    case recordingFailed
    case notRecording

    var errorDescription: String? {
        switch self {
        case .cameraUnavailable:
            return "Camera not available"
        case .permissionDenied:
            return "Camera permission denied"
        case .cameraNotFound:
            return "Camera device not found"
        case .cannotAddInput:
            return "Cannot add camera input to session"
        case .configurationFailed:
            return "Failed to configure camera session"
        case .microphoneNotFound:
            return "Microphone device not found"
        case .microphonePermissionDenied:
            return "Microphone permission denied"
        case .recordingFailed:
            return "Recording failed"
        case .notRecording:
            return "Not currently recording"
        }
    }

    var recoverySuggestion: String? {
        switch self {
        case .cameraUnavailable:
            return "Camera is not available on this device. Please use a physical device instead of the simulator."
        case .permissionDenied:
            return "Please grant camera access in Settings to use the teleprompter."
        case .cameraNotFound:
            return "Unable to access the camera device. Please try again."
        case .cannotAddInput:
            return "Failed to configure camera. Please restart the app."
        case .configurationFailed:
            return "Failed to configure camera. Please restart the app."
        case .microphoneNotFound:
            return "Unable to access the microphone. Please try again."
        case .microphonePermissionDenied:
            return "Please grant microphone access in Settings to record audio with your video."
        case .recordingFailed:
            return "Failed to save the recording. Please try again."
        case .notRecording:
            return "No active recording to stop."
        }
    }
}
