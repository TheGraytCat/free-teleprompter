//
//  PhotoLibraryService.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import Photos
import UIKit

/// Service class for managing Photo Library access and saving videos
@MainActor
class PhotoLibraryService {
    // MARK: - Singleton

    static let shared = PhotoLibraryService()

    private init() {}

    // MARK: - Authorization

    /// Checks the current Photo Library authorization status
    func checkAuthorizationStatus() -> PHAuthorizationStatus {
        return PHPhotoLibrary.authorizationStatus(for: .addOnly)
    }

    /// Requests Photo Library write-only access permission
    func requestAuthorization() async -> PHAuthorizationStatus {
        return await PHPhotoLibrary.requestAuthorization(for: .addOnly)
    }

    /// Returns true if the app is authorized to add photos
    var isAuthorized: Bool {
        let status = checkAuthorizationStatus()
        return status == .authorized || status == .limited
    }

    /// Opens the Settings app so user can grant Photo Library permission
    func openSettings() {
        guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
            return
        }

        if UIApplication.shared.canOpenURL(settingsUrl) {
            UIApplication.shared.open(settingsUrl)
        }
    }

    // MARK: - Save Video

    /// Saves a video to the Photo Library
    func saveVideo(at url: URL) async throws {
        let status = checkAuthorizationStatus()

        switch status {
        case .notDetermined:
            let newStatus = await requestAuthorization()
            guard newStatus == .authorized || newStatus == .limited else {
                throw PhotoLibraryError.permissionDenied
            }
        case .authorized, .limited:
            break
        case .denied, .restricted:
            throw PhotoLibraryError.permissionDenied
        @unknown default:
            throw PhotoLibraryError.permissionDenied
        }

        // Save video to Photo Library
        try await PHPhotoLibrary.shared().performChanges {
            PHAssetChangeRequest.creationRequestForAssetFromVideo(atFileURL: url)
        }
    }
}

// MARK: - Error Types

enum PhotoLibraryError: LocalizedError {
    case permissionDenied
    case saveFailed

    var errorDescription: String? {
        switch self {
        case .permissionDenied:
            return "Photo Library permission denied"
        case .saveFailed:
            return "Failed to save video to Photo Library"
        }
    }

    var recoverySuggestion: String? {
        switch self {
        case .permissionDenied:
            return "Please grant Photo Library access in Settings to save your videos."
        case .saveFailed:
            return "Unable to save video. Please try again."
        }
    }
}
