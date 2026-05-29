import CoreGraphics

// Border-radius scale + semantic shape tokens (port of tokens/radius.ts).
public enum Radius {
    public static let sm: CGFloat = 6
    public static let md: CGFloat = 10
    public static let lg: CGFloat = 16
    public static let xl: CGFloat = 24
    public static let full: CGFloat = 9999

    public static let all: [(name: String, value: CGFloat)] = [
        ("radius-sm", sm), ("radius-md", md), ("radius-lg", lg),
        ("radius-xl", xl), ("radius-full", full),
    ]
}

/// Semantic shape — describes intent rather than raw size.
///   square  → hard corners (tables, toolbars)
///   default → the standard (cards, inputs, buttons) == radius-md
///   pill    → fully rounded (tags, badges, avatars)
public enum Shape: String, CaseIterable, Sendable {
    case square, `default`, pill

    /// Resolved radius, scaled by the live theme's radius multiplier.
    public func radius(scale: CGFloat = 1) -> CGFloat {
        switch self {
        case .square: return 0
        case .default: return Radius.md * scale
        case .pill: return Radius.full
        }
    }
}
