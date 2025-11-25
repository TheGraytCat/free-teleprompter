//
//  CameraPreviewView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI
import AVFoundation

/// UIViewRepresentable wrapper for AVCaptureVideoPreviewLayer
struct CameraPreviewView: UIViewRepresentable {
    let cameraService: CameraService

    func makeUIView(context: Context) -> PreviewUIView {
        let view = PreviewUIView()
        view.backgroundColor = .black
        return view
    }

    func updateUIView(_ uiView: PreviewUIView, context: Context) {
        // Create and configure the preview layer
        if uiView.previewLayer == nil {
            let previewLayer = cameraService.createPreviewLayer()
            uiView.layer.addSublayer(previewLayer)
            uiView.previewLayer = previewLayer
        }

        // Update the preview layer frame to match the view bounds
        DispatchQueue.main.async {
            uiView.previewLayer?.frame = uiView.bounds
        }
    }

    // MARK: - PreviewUIView

    /// Custom UIView subclass that holds the preview layer
    class PreviewUIView: UIView {
        var previewLayer: AVCaptureVideoPreviewLayer?

        override func layoutSubviews() {
            super.layoutSubviews()
            // Ensure preview layer matches view bounds when layout changes
            previewLayer?.frame = bounds
        }
    }
}

/// Placeholder view shown when camera is unavailable
struct CameraUnavailablePlaceholder: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 16) {
                Image(systemName: "video.slash.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.white.opacity(0.7))

                Text("Camera not available")
                    .font(.title2)
                    .foregroundColor(.white)

                Text("Camera features require a physical device")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
        }
    }
}

#Preview("Camera Preview") {
    CameraPreviewView(cameraService: CameraService())
}

#Preview("Camera Unavailable") {
    CameraUnavailablePlaceholder()
}
