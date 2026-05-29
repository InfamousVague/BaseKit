import SwiftUI

// Text — polymorphic text with the full type scale + weights + tones.
// (port of primitives/text)

public enum TextTone: String, CaseIterable, Sendable {
    case primary, secondary, tertiary, disabled, accent
    case error, warning, success, info
}

public struct BaseText: View {
    @Environment(\.baseColors) private var colors

    private let content: String
    private var style: TypeStyle = TypeScale.base
    private var weight: Font.Weight?
    private var tone: TextTone = .primary
    private var mono: Bool = false
    private var alignment: TextAlignment = .leading

    public init(_ content: String) { self.content = content }

    public var body: some View {
        let w = weight ?? style.weight
        let font = mono ? BaseFont.mono(size: style.size, weight: w)
                        : BaseFont.sans(size: style.size, weight: w)
        Text(content)
            .font(font)
            .foregroundStyle(color)
            .lineSpacing(style.lineSpacing)
            .multilineTextAlignment(alignment)
    }

    private var color: Color {
        switch tone {
        case .primary: return colors.textPrimary
        case .secondary: return colors.textSecondary
        case .tertiary: return colors.textTertiary
        case .disabled: return colors.textDisabled
        case .accent: return colors.accentText
        case .error: return colors.errorBold
        case .warning: return colors.warningBold
        case .success: return colors.successBold
        case .info: return colors.infoBold
        }
    }

    // Chainable modifiers (mirror the TS prop API).
    public func scale(_ s: TypeStyle) -> BaseText { var c = self; c.style = s; return c }
    public func weight(_ w: Font.Weight) -> BaseText { var c = self; c.weight = w; return c }
    public func tone(_ t: TextTone) -> BaseText { var c = self; c.tone = t; return c }
    public func monospaced(_ on: Bool = true) -> BaseText { var c = self; c.mono = on; return c }
    public func align(_ a: TextAlignment) -> BaseText { var c = self; c.alignment = a; return c }
}
