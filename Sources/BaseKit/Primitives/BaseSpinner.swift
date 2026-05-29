import SwiftUI

// Spinner — indeterminate loading indicator. (port of primitives/spinner)
public struct BaseSpinner: View {
    @Environment(\.baseColors) private var colors
    @State private var spinning = false

    private let size: CGFloat
    private let explicitColor: Color?

    public init(size: CGFloat = 20, color: Color? = nil) {
        self.size = size
        self.explicitColor = color
    }

    public var body: some View {
        Circle()
            .trim(from: 0, to: 0.75)
            .stroke(explicitColor ?? colors.accent,
                    style: StrokeStyle(lineWidth: max(2, size * 0.12), lineCap: .round))
            .frame(width: size, height: size)
            .rotationEffect(.degrees(spinning ? 360 : 0))
            .animation(.linear(duration: 0.6).repeatForever(autoreverses: false), value: spinning)
            .onAppear { spinning = true }
    }
}
