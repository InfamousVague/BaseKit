import SwiftUI

// ---------------------------------------------------------------------------
// BaseTheme — the runtime theme object.
//
// Mirrors how the CSS layer resolves `:root` vs `[data-theme=dark]` plus the
// live-editable knobs the gallery exposes ("modify the kit"):
//   • appearance  — light / dark / follow-system
//   • accent ramp — swap the single accent (indigo → any chromatic ramp)
//   • radius scale — global radius multiplier (compact ↔ rounded)
//   • density      — control-height multiplier (compact ↔ comfortable)
// Components read the resolved `SemanticColors` + scales from the environment.
// ---------------------------------------------------------------------------

public enum BaseAppearance: String, CaseIterable, Sendable {
    case system, light, dark
}

public enum AccentChoice: String, CaseIterable, Sendable {
    // `mono` is the Base default — monochrome-first: the accent is the
    // high-contrast text color (white on dark, near-black on light), exactly
    // like Base's primary surfaces which use `color-text-primary`.
    case mono, indigo, blue, teal, green, purple, pink, amber, red

    /// Chromatic ramp backing this accent (gray stand-in for `mono`; the
    /// mono path is resolved directly in `resolved(dark:)`).
    public var ramp: ColorRamp {
        switch self {
        case .mono: return BaseColors.gray
        case .indigo: return BaseColors.accent
        case .blue: return BaseColors.blue
        case .teal: return BaseColors.teal
        case .green: return BaseColors.green
        case .purple: return BaseColors.purple
        case .pink: return BaseColors.pink
        case .amber: return BaseColors.amber
        case .red: return BaseColors.red
        }
    }

    /// Resolve the accent token set for the active scheme. `mono` flips with
    /// the scheme (white↔near-black) and carries a contrasting on-accent
    /// foreground so a white accent never renders white-on-white.
    public func resolved(dark: Bool) -> AccentResolved {
        let g = BaseColors.gray
        if self == .mono {
            if dark {
                return AccentResolved(
                    base: g[12], hover: g[11],
                    subtle: Color(hex: "rgba(255,255,255,0.12)"),
                    text: g[12], onAccent: g[1])
            } else {
                return AccentResolved(
                    base: g[1], hover: g[4],
                    subtle: g[11], text: g[1], onAccent: .white)
            }
        }
        let r = ramp
        return dark
            ? AccentResolved(base: r[6], hover: r[7], subtle: r[2], text: r[8], onAccent: .white)
            : AccentResolved(base: r[6], hover: r[5], subtle: r[11], text: r[5], onAccent: .white)
    }
}

@MainActor
@Observable
public final class BaseTheme {
    public var appearance: BaseAppearance = .dark
    /// Monochrome-first: Base's default accent is white/near-black, not a hue.
    public var accent: AccentChoice = .mono
    /// Global radius multiplier (0.5 = tighter, 1.5 = rounder).
    public var radiusScale: CGFloat = 1.0
    /// Control-density multiplier (0.85 = compact, 1.15 = comfortable).
    public var density: CGFloat = 1.0

    public init() {}

    /// Whether the effective scheme is dark, given the system scheme.
    public func isDark(system: ColorScheme) -> Bool {
        switch appearance {
        case .system: return system == .dark
        case .light: return false
        case .dark: return true
        }
    }

    /// Resolved semantic colors for the effective scheme.
    public func colors(system: ColorScheme) -> SemanticColors {
        let dark = isDark(system: system)
        return dark
            ? .dark(accent: accent.resolved(dark: true))
            : .light(accent: accent.resolved(dark: false))
    }

    public var preferredColorScheme: ColorScheme? {
        switch appearance {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

// ---------------------------------------------------------------------------
// Environment plumbing — components read `@Environment(\.baseColors)` etc.
// A single `.baseTheme(theme)` modifier on a root view wires everything.
// ---------------------------------------------------------------------------

private struct BaseColorsKey: EnvironmentKey {
    static let defaultValue = SemanticColors.dark(accent: AccentChoice.mono.resolved(dark: true))
}
private struct BaseIsDarkKey: EnvironmentKey {
    static let defaultValue = true
}
private struct BaseRadiusScaleKey: EnvironmentKey {
    static let defaultValue: CGFloat = 1.0
}
private struct BaseDensityKey: EnvironmentKey {
    static let defaultValue: CGFloat = 1.0
}

public extension EnvironmentValues {
    var baseColors: SemanticColors {
        get { self[BaseColorsKey.self] }
        set { self[BaseColorsKey.self] = newValue }
    }
    var baseIsDark: Bool {
        get { self[BaseIsDarkKey.self] }
        set { self[BaseIsDarkKey.self] = newValue }
    }
    var baseRadiusScale: CGFloat {
        get { self[BaseRadiusScaleKey.self] }
        set { self[BaseRadiusScaleKey.self] = newValue }
    }
    var baseDensity: CGFloat {
        get { self[BaseDensityKey.self] }
        set { self[BaseDensityKey.self] = newValue }
    }
}

private struct BaseThemeModifier: ViewModifier {
    @Environment(\.colorScheme) private var system
    let theme: BaseTheme

    func body(content: Content) -> some View {
        let dark = theme.isDark(system: system)
        let colors = theme.colors(system: system)
        content
            .environment(\.baseColors, colors)
            .environment(\.baseIsDark, dark)
            .environment(\.baseRadiusScale, theme.radiusScale)
            .environment(\.baseDensity, theme.density)
            .tint(colors.accent)
    }
}

public extension View {
    /// Wire a BaseTheme into the environment for all descendant Base
    /// components. Re-resolves automatically when the theme changes.
    func baseTheme(_ theme: BaseTheme) -> some View {
        modifier(BaseThemeModifier(theme: theme))
    }
}
