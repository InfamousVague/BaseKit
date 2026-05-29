import SwiftUI

// Badge — small status descriptor for counts, states, labels.
// (port of primitives/badge)

public enum BadgeVariant: String, CaseIterable, Sendable {
    case neutral, accent, success, warning, error, info
}

public struct BaseBadge: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale

    private let text: String
    private var variant: BadgeVariant = .neutral
    private var size: ControlSize = .md
    private var dot = false
    private var pill = false

    public init(_ text: String) { self.text = text }

    public var body: some View {
        HStack(spacing: Spacing.sp1 + 2) {
            if dot {
                Circle().fill(fg).frame(width: 6, height: 6)
            }
            Text(text)
                .font(BaseFont.sans(size: fontSize, weight: .medium))
        }
        .foregroundStyle(fg)
        .padding(.horizontal, hPad)
        .padding(.vertical, vPad)
        .background(bg)
        .clipShape(RoundedRectangle(cornerRadius: corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: corner, style: .continuous)
                .strokeBorder(borderColor, lineWidth: variant == .neutral ? 1 : 0)
        )
    }

    private var fontSize: CGFloat {
        switch size { case .sm: return 10; case .md: return 11; case .lg: return 13 }
    }
    private var hPad: CGFloat { switch size { case .sm: return 6; case .md: return 8; case .lg: return 10 } }
    private var vPad: CGFloat { switch size { case .sm: return 2; case .md: return 3; case .lg: return 4 } }
    private var corner: CGFloat { pill ? Radius.full : Radius.sm * radiusScale }

    private var trip: (subtle: Color, base: Color, bold: Color) {
        switch variant {
        case .neutral: return colors.status(.neutral)
        case .accent: return (colors.accentSubtle, colors.accent, colors.accentText)
        case .success: return colors.status(.success)
        case .warning: return colors.status(.warning)
        case .error: return colors.status(.error)
        case .info: return colors.status(.info)
        }
    }
    private var bg: Color { variant == .neutral ? colors.bgElevated : trip.subtle }
    private var fg: Color { variant == .neutral ? colors.textSecondary : trip.bold }
    private var borderColor: Color { colors.borderDefault }

    // Chainable modifiers.
    public func variant(_ v: BadgeVariant) -> BaseBadge { var c = self; c.variant = v; return c }
    public func size(_ s: ControlSize) -> BaseBadge { var c = self; c.size = s; return c }
    public func dot(_ on: Bool = true) -> BaseBadge { var c = self; c.dot = on; return c }
    public func pill(_ on: Bool = true) -> BaseBadge { var c = self; c.pill = on; return c }
}
