import SwiftUI

// Typography tokens (port of tokens/typography.ts).
public enum BaseFont {
    /// Inter if available, else the system sans. Matches the TS sans stack
    /// intent (Inter → -apple-system).
    public static func sans(size: CGFloat, weight: Font.Weight) -> Font {
        if let _ = NSFont(name: "Inter", size: size) {
            return .custom("Inter", size: size).weight(weight)
        }
        return .system(size: size, weight: weight)
    }

    /// JetBrains Mono if available, else the system monospaced.
    public static func mono(size: CGFloat, weight: Font.Weight) -> Font {
        for name in ["JetBrains Mono", "SF Mono", "Menlo"] {
            if let _ = NSFont(name: name, size: size) {
                return .custom(name, size: size).weight(weight)
            }
        }
        return .system(size: size, weight: weight, design: .monospaced)
    }
}

public enum FontWeight {
    public static let regular: Font.Weight = .regular   // 400
    public static let medium: Font.Weight = .medium     // 500
    public static let semibold: Font.Weight = .semibold // 600
    public static let bold: Font.Weight = .bold         // 700
    public static let heavy: Font.Weight = .heavy       // 800
}

/// One entry in the type scale.
public struct TypeStyle: Sendable {
    public let token: String
    public let size: CGFloat
    public let weight: Font.Weight
    public let lineHeight: CGFloat   // multiplier

    public var font: Font { BaseFont.sans(size: size, weight: weight) }
    /// SwiftUI line spacing is additive, so convert the multiplier.
    public var lineSpacing: CGFloat { max(0, size * (lineHeight - 1)) }
}

public enum TypeScale {
    public static let xs   = TypeStyle(token: "text-xs",   size: 11, weight: .regular,  lineHeight: 1.45)
    public static let sm   = TypeStyle(token: "text-sm",   size: 13, weight: .regular,  lineHeight: 1.45)
    public static let base = TypeStyle(token: "text-base", size: 15, weight: .regular,  lineHeight: 1.5)
    public static let lg   = TypeStyle(token: "text-lg",   size: 18, weight: .medium,   lineHeight: 1.4)
    public static let xl   = TypeStyle(token: "text-xl",   size: 22, weight: .semibold, lineHeight: 1.3)
    public static let xxl  = TypeStyle(token: "text-2xl",  size: 28, weight: .bold,     lineHeight: 1.25)
    public static let xxxl = TypeStyle(token: "text-3xl",  size: 36, weight: .bold,     lineHeight: 1.2)
    public static let xxxxl = TypeStyle(token: "text-4xl", size: 48, weight: .heavy,    lineHeight: 1.1)

    public static let all: [TypeStyle] = [xs, sm, base, lg, xl, xxl, xxxl, xxxxl]
}
