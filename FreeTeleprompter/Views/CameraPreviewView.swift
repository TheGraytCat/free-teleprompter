import SwiftUI
import AVFoundation

/// SwiftUI wrapper for AVCaptureVideoPreviewLayer
struct CameraPreviewView: UIViewRepresentable {
    let previewLayer: AVCaptureVideoPreviewLayer

    func makeUIView(context: Context) -> PreviewView {
        let view = PreviewView()
        view.backgroundColor = .black
        view.previewLayer = previewLayer
        return view
    }

    func updateUIView(_ uiView: PreviewView, context: Context) {
        // Layout is handled by PreviewView's layoutSubviews
    }

    class PreviewView: UIView {
        var previewLayer: AVCaptureVideoPreviewLayer? {
            didSet {
                oldValue?.removeFromSuperlayer()
                if let layer = previewLayer {
                    layer.videoGravity = .resizeAspectFill
                    self.layer.insertSublayer(layer, at: 0)
                }
                setNeedsLayout()
            }
        }

        override func layoutSubviews() {
            super.layoutSubviews()
            previewLayer?.frame = bounds
        }
    }
}

/// Placeholder view shown when camera is unavailable
struct CameraUnavailableView: View {
    let message: String

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 16) {
                Image(systemName: "video.slash")
                    .font(.system(size: 60))
                    .foregroundColor(.white)

                Text(message)
                    .font(.headline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
        }
    }
}

#Preview("Camera Preview") {
    let service = CameraService()
    return CameraPreviewView(previewLayer: service.previewLayer)
}

#Preview("Camera Unavailable") {
    CameraUnavailableView(message: "Camera not available")
}
