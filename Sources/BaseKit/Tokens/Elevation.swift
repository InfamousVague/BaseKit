import SwiftUI

// Shadow / depth tokens — adaptive light/dark (port of tokens/elevation.ts).
public struct ShadowStyle: Sendable {
    public let color: Color
    public let radius: CGFloat
    public let x: CGFloat
    public let y: CGFloat
}

public enum Elevation {
    public enum Level: String, CaseIterable, Sendable { case none, sm, md, lg }

    public static func shadow(_ level: Level, dark: Bool) -> ShadowStyle {
        // Opacity from the TS rem values (dark shadows are heavier).
        switch level {
        case .none:
            return ShadowStyle(color: .clear, radius: 0, x: 0, y: 0)
        case .sm:
            return ShadowStyle(color: .black.opacity(dark ? 0.30 : 0.05), radius: 1, x: 0, y: 1)
        case .md:
            return ShadowStyle(color: .black.opacity(dark ? 0.40 : 0.08), radius: 6, x: 0, y: 4)
        case .lg:
            return ShadowStyle(color: .black.opacity(dark ? 0.50 : 0.12), radius: 12, x: 0, y: 8)
        }
    }
}

public extension View {
    /// Apply a Base elevation shadow.
    @ViewBuilder
    func baseShadow(_ level: Elevation.Level, dark: Bool) -> some View {
        let s = Elevation.shadow(level, dark: dark)
        self.shadow(color: s.color, radius: s.radius, x: s.x, y: s.y)
    }
}
