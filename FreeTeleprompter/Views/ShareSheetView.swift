import SwiftUI
import Photos

/// SwiftUI wrapper for UIActivityViewController with Photo Library permission handling
struct ShareSheetView: UIViewControllerRepresentable {
    let activityItems: [Any]
    var applicationActivities: [UIActivity]? = nil
    var onComplete: ((Bool) -> Void)?

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(
            activityItems: activityItems,
            applicationActivities: applicationActivities
        )

        controller.completionWithItemsHandler = { activityType, completed, _, error in
            // Check if user selected "Save Video" option
            if activityType == .saveToCameraRoll && completed {
                // Check Photo Library permission status
                let status = PHPhotoLibrary.authorizationStatus(for: .addOnly)

                switch status {
                case .authorized, .limited:
                    // Permission granted, video saved successfully
                    onComplete?(true)

                case .denied, .restricted:
                    // Permission denied - show alert
                    DispatchQueue.main.async {
                        context.coordinator.showPermissionDeniedAlert()
                    }
                    onComplete?(false)

                case .notDetermined:
                    // This shouldn't happen as system handles permission request
                    // But handle it just in case
                    PHPhotoLibrary.requestAuthorization(for: .addOnly) { newStatus in
                        DispatchQueue.main.async {
                            if newStatus == .authorized || newStatus == .limited {
                                onComplete?(true)
                            } else {
                                context.coordinator.showPermissionDeniedAlert()
                                onComplete?(false)
                            }
                        }
                    }

                @unknown default:
                    onComplete?(false)
                }
            } else {
                // Other share activities or cancelled
                onComplete?(completed)
            }
        }

        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {
        // No updates needed
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    class Coordinator {
        func showPermissionDeniedAlert() {
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let rootViewController = windowScene.windows.first?.rootViewController else {
                return
            }

            let alert = UIAlertController(
                title: "Photo Library Access Denied",
                message: "FreeTeleprompter needs permission to save videos to your Photo Library. You can enable this in Settings.",
                preferredStyle: .alert
            )

            alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

            alert.addAction(UIAlertAction(title: "Open Settings", style: .default) { _ in
                if let settingsURL = URL(string: UIApplication.openSettingsURLString),
                   UIApplication.shared.canOpenURL(settingsURL) {
                    UIApplication.shared.open(settingsURL)
                }
            })

            // Find the topmost view controller to present the alert
            var topController = rootViewController
            while let presented = topController.presentedViewController {
                topController = presented
            }

            topController.present(alert, animated: true)
        }
    }
}
