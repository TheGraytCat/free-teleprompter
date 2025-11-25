import SwiftUI

/// Teleprompter overlay component that displays scrolling script text
/// over the camera preview during recording
struct TeleprompterOverlayView: View {
    // MARK: - Properties

    let scriptBody: String
    @Binding var scrollOffset: CGFloat
    @Binding var scrollSpeed: Double
    let isScrolling: Bool

    // MARK: - State

    @State private var timer: Timer?
    @State private var contentHeight: CGFloat = 0
    @State private var dragStartOffset: CGFloat = 0

    // Constants
    private let topPadding: CGFloat = 56  // Space for navigation bar elements

    // MARK: - Body

    var body: some View {
        GeometryReader { geometry in
            let overlayHeight = geometry.size.height * 0.45

            VStack(spacing: 0) {
                // Text overlay area (upper ~45% of screen)
                ZStack(alignment: .top) {
                    // Semi-transparent black background (70% opacity)
                    Color.black.opacity(0.7)

                    if scriptBody.isEmpty {
                        // Empty script warning
                        VStack(spacing: 12) {
                            Image(systemName: "exclamationmark.triangle")
                                .font(.system(size: 40))
                                .foregroundStyle(.yellow)
                            Text("Script is empty")
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text("Add text to your script to use the teleprompter")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.8))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                        .padding(.top, topPadding)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .accessibilityLabel("Warning")
                        .accessibilityValue("Script is empty")
                    } else {
                        // Script text using UIScrollView wrapper for proper content rendering
                        TeleprompterScrollView(
                            content: scriptBody,
                            scrollOffset: $scrollOffset,
                            topPadding: topPadding,
                            onDragStarted: {
                                stopAutoScroll()
                            },
                            onDragEnded: {
                                if isScrolling {
                                    startAutoScroll()
                                }
                            }
                        )
                    }
                }
                .frame(height: overlayHeight)

                // Spacer for bottom portion of screen (camera visible area)
                Spacer()
            }
        }
        .onChange(of: isScrolling) { newValue in
            if newValue {
                startAutoScroll()
            } else {
                stopAutoScroll()
            }
        }
        .onDisappear {
            stopAutoScroll()
        }
    }

    // MARK: - Auto-Scroll Methods

    /// Starts the auto-scroll timer based on current scroll speed
    private func startAutoScroll() {
        stopAutoScroll()

        guard !scriptBody.isEmpty else { return }

        // Timer fires every 0.03 seconds (~33 fps) for smooth scrolling
        // Speed is read fresh each tick so changes take effect immediately
        timer = Timer.scheduledTimer(withTimeInterval: 0.03, repeats: true) { [self] _ in
            // Calculate scroll increment based on current speed (1-10 range)
            // Speed 1 = slow (0.5 points per tick)
            // Speed 10 = fast (5.0 points per tick)
            let baseIncrement: CGFloat = 0.5
            let scrollIncrement = baseIncrement * scrollSpeed

            // Increment scroll offset (text moves up)
            DispatchQueue.main.async {
                scrollOffset += scrollIncrement
            }
        }

        // Add timer to common run loop mode so it works during UI interactions
        if let timer = timer {
            RunLoop.main.add(timer, forMode: .common)
        }
    }

    /// Stops the auto-scroll timer
    private func stopAutoScroll() {
        timer?.invalidate()
        timer = nil
    }
}

// MARK: - UIScrollView Wrapper for proper content rendering

struct TeleprompterScrollView: UIViewRepresentable {
    let content: String
    @Binding var scrollOffset: CGFloat
    let topPadding: CGFloat
    let onDragStarted: () -> Void
    let onDragEnded: () -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> UIScrollView {
        let scrollView = UIScrollView()
        scrollView.backgroundColor = .clear
        scrollView.showsVerticalScrollIndicator = false
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.delegate = context.coordinator
        scrollView.bounces = false

        // Create and configure label
        let label = UILabel()
        label.numberOfLines = 0
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 28, weight: .medium)
        label.text = content
        label.tag = 100

        scrollView.addSubview(label)

        return scrollView
    }

    func updateUIView(_ scrollView: UIScrollView, context: Context) {
        guard let label = scrollView.viewWithTag(100) as? UILabel else { return }

        // Update text if changed
        if label.text != content {
            label.text = content
        }

        // Calculate label size
        let maxWidth = scrollView.bounds.width - 40  // 20pt padding on each side
        let size = label.sizeThatFits(CGSize(width: maxWidth, height: .greatestFiniteMagnitude))

        // Position label with top padding and horizontal padding
        label.frame = CGRect(x: 20, y: topPadding, width: maxWidth, height: size.height)

        // Set content size (add padding at bottom for scrolling past end)
        let bottomPadding = scrollView.bounds.height
        scrollView.contentSize = CGSize(
            width: scrollView.bounds.width,
            height: size.height + topPadding + bottomPadding
        )

        // Update scroll position if not being dragged
        if !context.coordinator.isDragging {
            let targetOffset = CGPoint(x: 0, y: scrollOffset)
            if abs(scrollView.contentOffset.y - targetOffset.y) > 1 {
                scrollView.contentOffset = targetOffset
            }
        }
    }

    class Coordinator: NSObject, UIScrollViewDelegate {
        var parent: TeleprompterScrollView
        var isDragging = false

        init(_ parent: TeleprompterScrollView) {
            self.parent = parent
        }

        func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
            isDragging = true
            parent.onDragStarted()
        }

        func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
            if !decelerate {
                finishDragging(scrollView)
            }
        }

        func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
            finishDragging(scrollView)
        }

        func scrollViewDidScroll(_ scrollView: UIScrollView) {
            if isDragging {
                // Update the binding while dragging
                DispatchQueue.main.async {
                    self.parent.scrollOffset = max(0, scrollView.contentOffset.y)
                }
            }
        }

        private func finishDragging(_ scrollView: UIScrollView) {
            isDragging = false
            parent.scrollOffset = max(0, scrollView.contentOffset.y)
            parent.onDragEnded()
        }
    }
}

// MARK: - Preview

#Preview {
    struct PreviewWrapper: View {
        @State private var scrollOffset: CGFloat = 0
        @State private var scrollSpeed: Double = 5.0
        @State private var isScrolling = false

        var body: some View {
            ZStack {
                Color.gray.ignoresSafeArea()

                VStack {
                    TeleprompterOverlayView(
                        scriptBody: """
                        Hello and welcome to this teleprompter test. This is a sample script that demonstrates how the teleprompter overlay works.

                        The text should scroll smoothly from bottom to top as you record your video. You can adjust the speed using the slider at the bottom of the screen.

                        You can also drag the text up or down to reposition it manually, and the auto-scroll will continue from the new position.

                        This is perfect for content creators who want to deliver their lines naturally without memorization.
                        """,
                        scrollOffset: $scrollOffset,
                        scrollSpeed: $scrollSpeed,
                        isScrolling: isScrolling
                    )

                    Spacer()

                    HStack {
                        Text("Speed: \(Int(scrollSpeed))")
                            .foregroundStyle(.white)
                        Slider(value: $scrollSpeed, in: 1...10, step: 1)
                            .frame(width: 200)
                        Button(isScrolling ? "Stop" : "Start") {
                            isScrolling.toggle()
                        }
                    }
                    .padding()
                }
            }
        }
    }

    return PreviewWrapper()
}

#Preview("Empty Script") {
    struct PreviewWrapper: View {
        @State private var scrollOffset: CGFloat = 0
        @State private var scrollSpeed: Double = 5.0

        var body: some View {
            ZStack {
                Color.gray.ignoresSafeArea()

                TeleprompterOverlayView(
                    scriptBody: "",
                    scrollOffset: $scrollOffset,
                    scrollSpeed: $scrollSpeed,
                    isScrolling: false
                )
            }
        }
    }

    return PreviewWrapper()
}
