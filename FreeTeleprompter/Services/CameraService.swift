import AVFoundation
import SwiftUI
import Combine

/// Service class for managing camera capture session and video recording
class CameraService: NSObject, ObservableObject {
    // MARK: - Published Properties

    @Published var isSessionRunning = false
    @Published var cameraPosition: AVCaptureDevice.Position = .front
    @Published var authorizationStatus: AVAuthorizationStatus = .notDetermined
    @Published var microphoneAuthorizationStatus: AVAuthorizationStatus = .notDetermined
    @Published var isCameraAvailable = true
    @Published var isRecording = false
    @Published var errorMessage: String?

    // MARK: - Private Properties

    private let captureSession = AVCaptureSession()
    private var videoDeviceInput: AVCaptureDeviceInput?
    private var audioDeviceInput: AVCaptureDeviceInput?
    private var videoDataOutput: AVCaptureVideoDataOutput?
    private var audioDataOutput: AVCaptureAudioDataOutput?
    private let sessionQueue = DispatchQueue(label: "com.freeteleprompter.sessionQueue")

    // Recording properties
    private var assetWriter: AVAssetWriter?
    private var assetWriterVideoInput: AVAssetWriterInput?
    private var assetWriterAudioInput: AVAssetWriterInput?
    private var recordingURL: URL?
    private var isWriting = false
    private var sessionAtSourceTime: CMTime?
    private var recordingCompletion: ((Result<URL, Error>) -> Void)?

    // Preview layer - must be stored property to avoid recreation on each access
    private(set) lazy var previewLayer: AVCaptureVideoPreviewLayer = {
        let layer = AVCaptureVideoPreviewLayer(session: captureSession)
        layer.videoGravity = .resizeAspectFill
        return layer
    }()

    // MARK: - Initialization

    override init() {
        super.init()
        checkCameraAvailability()
        checkAuthorizationStatus()
        checkMicrophoneAuthorizationStatus()
        setupBackgroundObserver()
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    // MARK: - Permission Handling

    /// Checks the current camera authorization status
    func checkAuthorizationStatus() {
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        DispatchQueue.main.async {
            self.authorizationStatus = status
        }
    }

    /// Requests camera permission from the user
    /// - Parameter completion: Closure called with the granted status
    func requestCameraPermission(completion: @escaping (Bool) -> Void) {
        AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
            DispatchQueue.main.async {
                self?.authorizationStatus = granted ? .authorized : .denied
                completion(granted)
            }
        }
    }

    /// Opens the Settings app to allow user to enable camera permission
    func openSettings() {
        guard let settingsURL = URL(string: UIApplication.openSettingsURLString) else {
            return
        }

        if UIApplication.shared.canOpenURL(settingsURL) {
            UIApplication.shared.open(settingsURL)
        }
    }

    /// Checks the current microphone authorization status
    func checkMicrophoneAuthorizationStatus() {
        let status = AVCaptureDevice.authorizationStatus(for: .audio)
        DispatchQueue.main.async {
            self.microphoneAuthorizationStatus = status
        }
    }

    /// Requests microphone permission from the user
    /// - Parameter completion: Closure called with the granted status
    func requestMicrophonePermission(completion: @escaping (Bool) -> Void) {
        AVCaptureDevice.requestAccess(for: .audio) { [weak self] granted in
            DispatchQueue.main.async {
                self?.microphoneAuthorizationStatus = granted ? .authorized : .denied
                completion(granted)
            }
        }
    }

    // MARK: - Camera Availability

    private func checkCameraAvailability() {
        #if targetEnvironment(simulator)
        DispatchQueue.main.async {
            self.isCameraAvailable = false
            self.errorMessage = "Camera not available on simulator"
        }
        #else
        let frontCamera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front)
        let backCamera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back)

        DispatchQueue.main.async {
            self.isCameraAvailable = (frontCamera != nil || backCamera != nil)
            if !self.isCameraAvailable {
                self.errorMessage = "Camera not available"
            }
        }
        #endif
    }

    // MARK: - Session Configuration

    /// Configures and starts the capture session
    func startSession() {
        guard isCameraAvailable else {
            DispatchQueue.main.async {
                self.errorMessage = "Camera not available"
            }
            return
        }

        guard authorizationStatus == .authorized else {
            requestCameraPermission { [weak self] granted in
                if granted {
                    self?.startSession()
                }
            }
            return
        }

        sessionQueue.async { [weak self] in
            self?.configureSession()
        }
    }

    /// Stops the capture session
    func stopSession() {
        sessionQueue.async { [weak self] in
            guard let self = self, self.captureSession.isRunning else { return }
            self.captureSession.stopRunning()

            DispatchQueue.main.async {
                self.isSessionRunning = false
            }
        }
    }

    private func configureSession() {
        guard !captureSession.isRunning else { return }

        captureSession.beginConfiguration()

        // Set session preset for high quality video
        if captureSession.canSetSessionPreset(.high) {
            captureSession.sessionPreset = .high
        }

        // Add video input
        do {
            try addVideoInput(for: cameraPosition)
            try addAudioInput()
            try addVideoDataOutput()
            try addAudioDataOutput()
            captureSession.commitConfiguration()
            captureSession.startRunning()

            DispatchQueue.main.async {
                self.isSessionRunning = true
                self.errorMessage = nil
            }
        } catch {
            captureSession.commitConfiguration()
            DispatchQueue.main.async {
                self.errorMessage = "Failed to configure camera: \(error.localizedDescription)"
                self.isCameraAvailable = false
            }
        }
    }

    private func addVideoInput(for position: AVCaptureDevice.Position) throws {
        // Remove existing video input if any
        if let existingInput = videoDeviceInput {
            captureSession.removeInput(existingInput)
        }

        // Get camera device for the specified position
        guard let camera = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: position) else {
            throw CameraServiceError.cameraUnavailable
        }

        // Create device input
        let videoInput = try AVCaptureDeviceInput(device: camera)

        // Add input to session
        guard captureSession.canAddInput(videoInput) else {
            throw CameraServiceError.cannotAddInput
        }

        captureSession.addInput(videoInput)
        videoDeviceInput = videoInput
    }

    private func addAudioInput() throws {
        // Remove existing audio input if any
        if let existingInput = audioDeviceInput {
            captureSession.removeInput(existingInput)
        }

        // Get audio device
        guard let audioDevice = AVCaptureDevice.default(for: .audio) else {
            throw CameraServiceError.audioUnavailable
        }

        // Create audio input
        let audioInput = try AVCaptureDeviceInput(device: audioDevice)

        // Add input to session
        guard captureSession.canAddInput(audioInput) else {
            throw CameraServiceError.cannotAddInput
        }

        captureSession.addInput(audioInput)
        audioDeviceInput = audioInput
    }

    private func addVideoDataOutput() throws {
        let output = AVCaptureVideoDataOutput()
        output.setSampleBufferDelegate(self, queue: sessionQueue)
        output.alwaysDiscardsLateVideoFrames = true

        guard captureSession.canAddOutput(output) else {
            throw CameraServiceError.cannotAddOutput
        }

        captureSession.addOutput(output)
        videoDataOutput = output

        // Configure video orientation
        if let connection = output.connection(with: .video) {
            if connection.isVideoOrientationSupported {
                connection.videoOrientation = .portrait
            }
            if connection.isVideoStabilizationSupported {
                connection.preferredVideoStabilizationMode = .auto
            }
        }
    }

    private func addAudioDataOutput() throws {
        let output = AVCaptureAudioDataOutput()
        output.setSampleBufferDelegate(self, queue: sessionQueue)

        guard captureSession.canAddOutput(output) else {
            throw CameraServiceError.cannotAddOutput
        }

        captureSession.addOutput(output)
        audioDataOutput = output
    }

    // MARK: - Camera Switching

    /// Toggles between front and rear cameras
    func switchCamera() {
        guard isCameraAvailable else { return }

        sessionQueue.async { [weak self] in
            guard let self = self else { return }

            let newPosition: AVCaptureDevice.Position = self.cameraPosition == .front ? .back : .front

            self.captureSession.beginConfiguration()

            do {
                try self.addVideoInput(for: newPosition)
                self.captureSession.commitConfiguration()

                DispatchQueue.main.async {
                    self.cameraPosition = newPosition
                    self.errorMessage = nil
                }
            } catch {
                self.captureSession.commitConfiguration()
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to switch camera: \(error.localizedDescription)"
                }
            }
        }
    }

    // MARK: - Background Handling

    private func setupBackgroundObserver() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appWillResignActive),
            name: UIApplication.willResignActiveNotification,
            object: nil
        )
    }

    @objc private func appWillResignActive() {
        if isRecording {
            stopRecording()
        }
    }

    // MARK: - Recording Methods

    /// Starts video recording
    /// - Parameter completion: Closure called when recording finishes with the file URL or error
    func startRecording(completion: @escaping (Result<URL, Error>) -> Void) {
        guard !isRecording else {
            completion(.failure(CameraServiceError.alreadyRecording))
            return
        }

        // Check microphone permission
        guard microphoneAuthorizationStatus == .authorized else {
            requestMicrophonePermission { [weak self] granted in
                if granted {
                    self?.startRecording(completion: completion)
                } else {
                    completion(.failure(CameraServiceError.microphonePermissionDenied))
                }
            }
            return
        }

        recordingCompletion = completion

        sessionQueue.async { [weak self] in
            guard let self = self else { return }

            do {
                try self.setupAssetWriter()
                DispatchQueue.main.async {
                    self.isRecording = true
                }
            } catch {
                DispatchQueue.main.async {
                    self.isRecording = false
                    completion(.failure(error))
                }
            }
        }
    }

    /// Stops video recording and finalizes the file
    func stopRecording() {
        guard isRecording else { return }

        sessionQueue.async { [weak self] in
            guard let self = self else { return }

            DispatchQueue.main.async {
                self.isRecording = false
            }

            self.finalizeRecording()
        }
    }

    /// Deletes the temporary recording file
    /// - Parameter url: The URL of the file to delete
    func cleanupRecording(at url: URL) {
        try? FileManager.default.removeItem(at: url)
    }

    // MARK: - AVAssetWriter Setup

    private func setupAssetWriter() throws {
        // Generate unique temporary file URL
        let fileName = "recording_\(UUID().uuidString).mov"
        let tempDir = FileManager.default.temporaryDirectory
        let fileURL = tempDir.appendingPathComponent(fileName)

        // Remove file if it already exists
        try? FileManager.default.removeItem(at: fileURL)

        // Create AVAssetWriter
        let writer = try AVAssetWriter(outputURL: fileURL, fileType: .mov)

        // Get video dimensions from current camera
        guard let videoDevice = videoDeviceInput?.device else {
            throw CameraServiceError.assetWriterSetupFailed
        }

        let formatDescription = videoDevice.activeFormat.formatDescription
        let videoDimensions = CMVideoFormatDescriptionGetDimensions(formatDescription)

        // For portrait recording, swap width and height since camera reports landscape dimensions
        let videoWidth = videoDimensions.height  // Swapped for portrait
        let videoHeight = videoDimensions.width  // Swapped for portrait

        // Configure video input with portrait dimensions
        let videoSettings: [String: Any] = [
            AVVideoCodecKey: AVVideoCodecType.h264,
            AVVideoWidthKey: videoWidth,
            AVVideoHeightKey: videoHeight
        ]

        let videoInput = AVAssetWriterInput(mediaType: .video, outputSettings: videoSettings)
        videoInput.expectsMediaDataInRealTime = true

        // Set video transform based on camera position
        // Since connection.videoOrientation = .portrait, frames are already in portrait orientation
        // We only need to mirror horizontally for front camera (selfie mode)
        if cameraPosition == .front {
            // Mirror horizontally for front camera (selfie mode)
            videoInput.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        // Back camera needs no transform

        guard writer.canAdd(videoInput) else {
            throw CameraServiceError.cannotAddWriterInput
        }
        writer.add(videoInput)

        // Configure audio input
        let audioSettings: [String: Any] = [
            AVFormatIDKey: kAudioFormatMPEG4AAC,
            AVNumberOfChannelsKey: 1,
            AVSampleRateKey: 44100.0,
            AVEncoderBitRateKey: 64000
        ]

        let audioInput = AVAssetWriterInput(mediaType: .audio, outputSettings: audioSettings)
        audioInput.expectsMediaDataInRealTime = true

        guard writer.canAdd(audioInput) else {
            throw CameraServiceError.cannotAddWriterInput
        }
        writer.add(audioInput)

        // Store references
        assetWriter = writer
        assetWriterVideoInput = videoInput
        assetWriterAudioInput = audioInput
        recordingURL = fileURL
        sessionAtSourceTime = nil
        isWriting = false
    }

    private func finalizeRecording() {
        guard let writer = assetWriter,
              let url = recordingURL else {
            recordingCompletion?(.failure(CameraServiceError.recordingNotStarted))
            recordingCompletion = nil
            return
        }

        assetWriterVideoInput?.markAsFinished()
        assetWriterAudioInput?.markAsFinished()

        writer.finishWriting { [weak self] in
            guard let self = self else { return }

            DispatchQueue.main.async {
                if writer.status == .completed {
                    self.recordingCompletion?(.success(url))
                } else if let error = writer.error {
                    self.recordingCompletion?(.failure(error))
                } else {
                    self.recordingCompletion?(.failure(CameraServiceError.recordingFailed))
                }

                self.recordingCompletion = nil
                self.assetWriter = nil
                self.assetWriterVideoInput = nil
                self.assetWriterAudioInput = nil
                self.recordingURL = nil
                self.sessionAtSourceTime = nil
                self.isWriting = false
            }
        }
    }
}

// MARK: - AVCaptureVideoDataOutputSampleBufferDelegate & AVCaptureAudioDataOutputSampleBufferDelegate

extension CameraService: AVCaptureVideoDataOutputSampleBufferDelegate, AVCaptureAudioDataOutputSampleBufferDelegate {
    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard isRecording,
              let writer = assetWriter,
              CMSampleBufferDataIsReady(sampleBuffer) else {
            return
        }

        let timestamp = CMSampleBufferGetPresentationTimeStamp(sampleBuffer)

        // Start writing session on first frame
        if !isWriting {
            if writer.startWriting() {
                writer.startSession(atSourceTime: timestamp)
                sessionAtSourceTime = timestamp
                isWriting = true
            } else {
                return
            }
        }

        // Write video samples
        if output == videoDataOutput,
           let videoInput = assetWriterVideoInput,
           videoInput.isReadyForMoreMediaData {
            videoInput.append(sampleBuffer)
        }

        // Write audio samples
        if output == audioDataOutput,
           let audioInput = assetWriterAudioInput,
           audioInput.isReadyForMoreMediaData {
            audioInput.append(sampleBuffer)
        }
    }
}

// MARK: - Error Types

enum CameraServiceError: LocalizedError {
    case cameraUnavailable
    case audioUnavailable
    case cannotAddInput
    case cannotAddOutput
    case cannotAddWriterInput
    case permissionDenied
    case microphonePermissionDenied
    case alreadyRecording
    case recordingNotStarted
    case recordingFailed
    case assetWriterSetupFailed

    var errorDescription: String? {
        switch self {
        case .cameraUnavailable:
            return "Camera is not available on this device"
        case .audioUnavailable:
            return "Audio device is not available"
        case .cannotAddInput:
            return "Cannot add input to capture session"
        case .cannotAddOutput:
            return "Cannot add output to capture session"
        case .cannotAddWriterInput:
            return "Cannot add input to asset writer"
        case .permissionDenied:
            return "Camera permission denied"
        case .microphonePermissionDenied:
            return "Microphone permission denied. Please enable microphone access in Settings."
        case .alreadyRecording:
            return "Recording is already in progress"
        case .recordingNotStarted:
            return "Recording was not started"
        case .recordingFailed:
            return "Recording failed to complete"
        case .assetWriterSetupFailed:
            return "Failed to setup video recording"
        }
    }
}
