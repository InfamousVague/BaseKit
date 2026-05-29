import SwiftUI

// Glassmorphism tokens — adaptive light/dark (port of tokens/glass.ts).
public struct GlassStyle: Sendable {
    public var bg: Color
    public var bgElevated: Color
    public var bgSubtle: Color
    public var blur: CGFloat
    public var border: Color
    public var borderStrong: Color
    public var borderWidth: CGFloat
    public var shadow: ShadowStyle
}

public enum Glass {
    public static func style(dark: Bool) -> GlassStyle {
        if dark {
            return GlassStyle(
                bg: Color(hex: "rgba(10,10,10,0.65)"),
                bgElevated: Color(hex: "rgba(26,26,26,0.75)"),
                bgSubtle: Color(hex: "rgba(10,10,10,0.40)"),
                blur: 20,
                border: Color(hex: "rgba(255,255,255,0.08)"),
                borderStrong: Color(hex: "rgba(255,255,255,0.15)"),
                borderWidth: 1,
                shadow: ShadowStyle(color: .black.opacity(0.4), radius: 12, x: 0, y: 4)
            )
        }
        return GlassStyle(
            bg: Color(hex: "rgba(255,255,255,0.72)"),
            bgElevated: Color(hex: "rgba(255,255,255,0.85)"),
            bgSubtle: Color(hex: "rgba(255,255,255,0.45)"),
            blur: 16,
            border: Color(hex: "rgba(255,255,255,0.18)"),
            borderStrong: Color(hex: "rgba(255,255,255,0.35)"),
            borderWidth: 1,
            shadow: ShadowStyle(color: .black.opacity(0.06), radius: 12, x: 0, y: 4)
        )
    }
}
