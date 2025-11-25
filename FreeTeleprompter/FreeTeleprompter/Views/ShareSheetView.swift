//
//  ShareSheetView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI
import UIKit

/// SwiftUI wrapper for UIActivityViewController with completion handling
struct ShareSheetView: UIViewControllerRepresentable {
    // MARK: - Properties

    let videoURL: URL
    let onDismiss: (Bool, UIActivity.ActivityType?) -> Void

    // MARK: - Coordinator

    func makeCoordinator() -> Coordinator {
        Coordinator(onDismiss: onDismiss)
    }

    // MARK: - UIViewControllerRepresentable

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(
            activityItems: [videoURL],
            applicationActivities: nil
        )

        // Set completion handler
        controller.completionWithItemsHandler = { activityType, completed, _, error in
            // Error is handled by the system's share sheet UI
            context.coordinator.handleCompletion(completed: completed, activityType: activityType)
        }

        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {
        // No update needed
    }

    // MARK: - Coordinator

    class Coordinator {
        let onDismiss: (Bool, UIActivity.ActivityType?) -> Void

        init(onDismiss: @escaping (Bool, UIActivity.ActivityType?) -> Void) {
            self.onDismiss = onDismiss
        }

        func handleCompletion(completed: Bool, activityType: UIActivity.ActivityType?) {
            onDismiss(completed, activityType)
        }
    }
}
