//
//  TeleprompterOverlayView.swift
//  FreeTeleprompter
//
//  Created on 2025-11-25.
//

import SwiftUI

/// Overlay component that displays script text with auto-scrolling functionality
struct TeleprompterOverlayView: View {
    // MARK: - Properties

    let scriptBody: String
    @Binding var scrollOffset: CGFloat
    @Binding var scrollSpeed: Double
    let isScrolling: Bool

    // MARK: - Private State

    @State private var timer: Timer?
    @State private var contentHeight: CGFloat = 0
    @State private var lastDragValue: CGFloat = 0

    // MARK: - Constants

    private let overlayHeightRatio: CGFloat = 0.4  // 40% of screen height
    private let backgroundOpacity: CGFloat = 0.7
    private let fontSize: CGFloat = 32
    private let textPadding: CGFloat = 20

    // MARK: - Body

    var body: some View {
        GeometryReader { geometry in
            let overlayHeight = geometry.size.height * overlayHeightRatio

            VStack(spacing: 0) {
                // Text overlay in upper ~40% of screen
                ZStack {
                    // Semi-transparent black background
                    Color.black.opacity(backgroundOpacity)

                    if scriptBody.isEmpty {
                        // Warning for empty script
                        Text("No script text available")
                            .font(.system(size: 20, weight: .medium))
                            .foregroundColor(.yellow)
                            .multilineTextAlignment(.center)
                            .padding()
                    } else {
                        // Scrolling text content with clipping
                        GeometryReader { textAreaGeometry in
                            Text(scriptBody)
                                .font(.system(size: fontSize, weight: .medium))
                                .foregroundColor(.white)
                                .multilineTextAlignment(.leading)
                                .padding(.horizontal, textPadding)
                                .frame(width: textAreaGeometry.size.width, alignment: .topLeading)
                                .fixedSize(horizontal: false, vertical: true)
                                .background(
                                    GeometryReader { textGeometry in
                                        Color.clear
                                            .onAppear {
                                                contentHeight = textGeometry.size.height
                                            }
                                            .onChange(of: textGeometry.size.height) { newHeight in
                                                contentHeight = newHeight
                                            }
                                    }
                                )
                                .offset(y: -scrollOffset)
                        }
                    }
                }
                .frame(height: overlayHeight)
                .clipped()
                .contentShape(Rectangle())
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            // Calculate delta from last drag position
                            let delta = value.translation.height - lastDragValue
                            lastDragValue = value.translation.height

                            // Update scroll offset (drag up = positive delta = scroll down)
                            let newOffset = scrollOffset - delta
                            // Clamp to valid range
                            scrollOffset = max(0, newOffset)
                        }
                        .onEnded { _ in
                            lastDragValue = 0
                        }
                )

                Spacer()
            }
        }
        .onAppear {
            // Ensure text is visible from the start
            scrollOffset = 0
        }
        .onChange(of: isScrolling) { newValue in
            if newValue {
                startAutoScroll()
            } else {
                stopAutoScroll()
            }
        }
        .onChange(of: scrollSpeed) { _ in
            // Restart timer with new speed if currently scrolling
            if isScrolling {
                startAutoScroll()
            }
        }
        .onDisappear {
            stopAutoScroll()
        }
    }

    // MARK: - Auto-Scroll Functions

    /// Starts the auto-scroll timer based on current scroll speed
    private func startAutoScroll() {
        stopAutoScroll()

        // Don't scroll if script is empty
        guard !scriptBody.isEmpty else { return }

        // Calculate scroll increment based on speed (1-10)
        // Higher speed = larger increment
        let baseIncrement: CGFloat = 0.8
        let speedMultiplier = scrollSpeed / 5.0  // Normalize around default speed of 5
        let scrollIncrement = baseIncrement * speedMultiplier

        // Timer fires at 60 FPS for smooth scrolling
        let timerInterval: TimeInterval = 1.0 / 60.0

        timer = Timer.scheduledTimer(withTimeInterval: timerInterval, repeats: true) { _ in
            // Increase offset to scroll up (text moves upward)
            scrollOffset += scrollIncrement
        }
    }

    /// Stops the auto-scroll timer
    private func stopAutoScroll() {
        timer?.invalidate()
        timer = nil
    }
}

// MARK: - Preview

#Preview {
    struct PreviewWrapper: View {
        @State private var scrollOffset: CGFloat = 0
        @State private var scrollSpeed: Double = 5.0
        @State private var isScrolling = true

        var body: some View {
            ZStack {
                Color.gray.ignoresSafeArea()

                TeleprompterOverlayView(
                    scriptBody: sampleScript,
                    scrollOffset: $scrollOffset,
                    scrollSpeed: $scrollSpeed,
                    isScrolling: isScrolling
                )

                VStack {
                    Spacer()

                    VStack(spacing: 10) {
                        HStack {
                            Text("Speed: \(Int(scrollSpeed))")
                                .foregroundColor(.white)
                            Slider(value: $scrollSpeed, in: 1...10, step: 1)
                        }

                        Button(isScrolling ? "Stop Scrolling" : "Start Scrolling") {
                            isScrolling.toggle()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                    .background(Color.black.opacity(0.7))
                    .cornerRadius(10)
                    .padding()
                }
            }
        }

        private var sampleScript: String {
            """
            Welcome to Free Teleprompter!

            This is a sample script to demonstrate the teleprompter functionality.

            The text will scroll smoothly from bottom to top as you record your video.

            You can adjust the scroll speed using the slider at the bottom of the screen.

            You can also drag the text up or down to reposition it manually.

            The auto-scroll will continue from wherever you leave it after dragging.

            This makes it easy to pause and re-read a section, or skip ahead if needed.

            The teleprompter overlay appears only on your screen during recording.

            It is NOT burned into the recorded video, so your viewers won't see it.

            Happy recording!
            """
        }
    }

    return PreviewWrapper()
}
