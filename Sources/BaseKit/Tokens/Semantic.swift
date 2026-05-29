import SwiftUI

// ---------------------------------------------------------------------------
// SEMANTIC TOKENS (port of colorSemantic in tokens/color.ts)
//
// The tokens components actually use. Resolved per color-scheme. The live
// theme (BaseTheme) can swap the accent, so accent-derived tokens come from
// an `AccentResolved` (which also carries the on-accent foreground, so a
// white/mono accent never produces white-on-white).
// ---------------------------------------------------------------------------

/// The four accent-derived colors plus the foreground that sits *on* an
/// accent fill (button label, checkmark, slider thumb, toggle knob).
public struct AccentResolved: Sendable {
    public var base: Color
    public var hover: Color
    public var subtle: Color
    public var text: Color
    public var onAccent: Color
}

public struct SemanticColors: Sendable {
    // Surfaces
    public var bgPrimary: Color
    public var bgSecondary: Color
    public var bgElevated: Color
    public var bgInset: Color

    // Text
    public var textPrimary: Color
    public var textSecondary: Color
    public var textTertiary: Color
    public var textDisabled: Color

    // Borders
    public var borderDefault: Color
    public var borderSubtle: Color
    public var borderStrong: Color

    // Interactive (accent-derived)
    public var accent: Color
    public var accentHover: Color
    public var accentSubtle: Color
    public var accentText: Color
    /// Foreground for content sitting on an accent fill.
    public var accentForeground: Color

    // Overlay
    public var overlay: Color
    public var overlayHeavy: Color

    // Skeleton
    public var skeleton: Color
    public var skeletonShimmer: Color

    // Status — subtle / base / bold per intent
    public var errorSubtle: Color, error: Color, errorBold: Color
    public var warningSubtle: Color, warning: Color, warningBold: Color
    public var successSubtle: Color, success: Color, successBold: Color
    public var infoSubtle: Color, info: Color, infoBold: Color
    public var neutralSubtle: Color

    public func status(_ intent: StatusIntent) -> (subtle: Color, base: Color, bold: Color) {
        switch intent {
        case .error: return (errorSubtle, error, errorBold)
        case .warning: return (warningSubtle, warning, warningBold)
        case .success: return (successSubtle, success, successBold)
        case .info: return (infoSubtle, info, infoBold)
        case .neutral: return (neutralSubtle, BaseColors.gray[7], BaseColors.gray[9])
        }
    }
}

public extension SemanticColors {
    /// Light scheme, parameterised by the resolved accent.
    static func light(accent a: AccentResolved) -> SemanticColors {
        let g = BaseColors.gray
        return SemanticColors(
            bgPrimary: .white,
            bgSecondary: Color(hex: "#FAFAFA"),
            bgElevated: .white,
            bgInset: g[11],
            textPrimary: g[1],
            textSecondary: g[7],
            textTertiary: g[8],
            textDisabled: g[10],
            borderDefault: g[11],
            borderSubtle: Color(hex: "#F0F0F2"),
            borderStrong: g[10],
            accent: a.base,
            accentHover: a.hover,
            accentSubtle: a.subtle,
            accentText: a.text,
            accentForeground: a.onAccent,
            overlay: Color(hex: "rgba(0,0,0,0.04)"),
            overlayHeavy: Color(hex: "rgba(0,0,0,0.08)"),
            skeleton: g[11],
            skeletonShimmer: .white,
            errorSubtle: StatusColors.error.subtle, error: StatusColors.error.base, errorBold: StatusColors.error.bold,
            warningSubtle: StatusColors.warning.subtle, warning: StatusColors.warning.base, warningBold: StatusColors.warning.bold,
            successSubtle: StatusColors.success.subtle, success: StatusColors.success.base, successBold: StatusColors.success.bold,
            infoSubtle: StatusColors.info.subtle, info: StatusColors.info.base, infoBold: StatusColors.info.bold,
            neutralSubtle: g[11]
        )
    }

    /// Dark scheme, parameterised by the resolved accent.
    static func dark(accent a: AccentResolved) -> SemanticColors {
        let g = BaseColors.gray
        return SemanticColors(
            bgPrimary: g[1],
            bgSecondary: g[2],
            bgElevated: g[3],
            bgInset: g[1],
            textPrimary: g[12],
            textSecondary: g[9],
            textTertiary: g[8],
            textDisabled: g[6],
            borderDefault: Color(hex: "rgba(255,255,255,0.08)"),
            borderSubtle: Color(hex: "rgba(255,255,255,0.05)"),
            borderStrong: Color(hex: "rgba(255,255,255,0.14)"),
            accent: a.base,
            accentHover: a.hover,
            accentSubtle: a.subtle,
            accentText: a.text,
            accentForeground: a.onAccent,
            overlay: Color(hex: "rgba(255,255,255,0.03)"),
            overlayHeavy: Color(hex: "rgba(255,255,255,0.06)"),
            skeleton: g[4],
            skeletonShimmer: g[5],
            errorSubtle: BaseColors.red[2], error: BaseColors.red[7], errorBold: BaseColors.red[8],
            warningSubtle: BaseColors.amber[2], warning: BaseColors.amber[7], warningBold: BaseColors.amber[8],
            successSubtle: BaseColors.green[2], success: BaseColors.green[7], successBold: BaseColors.green[8],
            infoSubtle: BaseColors.blue[2], info: BaseColors.blue[7], infoBold: BaseColors.blue[8],
            neutralSubtle: g[3]
        )
    }
}
