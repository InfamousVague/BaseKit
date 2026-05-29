import CoreGraphics

// 8-step spacing scale on a 4px grid (port of tokens/spacing.ts).
public enum Spacing {
    public static let sp1: CGFloat = 4
    public static let sp2: CGFloat = 8
    public static let sp3: CGFloat = 12
    public static let sp4: CGFloat = 16
    public static let sp6: CGFloat = 24
    public static let sp8: CGFloat = 32
    public static let sp12: CGFloat = 48
    public static let sp16: CGFloat = 64

    /// Named scale, for the gallery token browser.
    public static let all: [(name: String, value: CGFloat)] = [
        ("sp-1", sp1), ("sp-2", sp2), ("sp-3", sp3), ("sp-4", sp4),
        ("sp-6", sp6), ("sp-8", sp8), ("sp-12", sp12), ("sp-16", sp16),
    ]
}
