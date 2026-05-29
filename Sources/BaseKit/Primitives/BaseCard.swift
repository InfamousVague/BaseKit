import SwiftUI

// Card — a surface container with optional header/footer slots.
// (port of primitives/card)

public enum CardVariant: String, CaseIterable, Sendable {
    case elevated, outlined, filled, glass
}

public struct BaseCard<Content: View>: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseIsDark) private var isDark
    @Environment(\.baseRadiusScale) private var radiusScale

    private var variant: CardVariant = .outlined
    private var padding: CGFloat = Spacing.sp4
    private let content: Content

    public init(variant: CardVariant = .outlined,
                padding: CGFloat = Spacing.sp4,
                @ViewBuilder content: () -> Content) {
        self.variant = variant
        self.padding = padding
        self.content = content()
    }

    public var body: some View {
        content
            .padding(padding)
            .background(background)
            .overlay(
                RoundedRectangle(cornerRadius: corner, style: .continuous)
                    .strokeBorder(border, lineWidth: border == .clear ? 0 : 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: corner, style: .continuous))
            .modifier(CardShadow(variant: variant, isDark: isDark))
    }

    private var corner: CGFloat { Radius.lg * radiusScale }

    @ViewBuilder private var background: some View {
        switch variant {
        case .elevated: colors.bgElevated
        case .outlined: colors.bgSecondary
        case .filled: colors.bgInset
        case .glass: Glass.style(dark: isDark).bg
        }
    }

    private var border: Color {
        switch variant {
        case .outlined: return colors.borderDefault
        case .glass: return Glass.style(dark: isDark).border
        default: return .clear
        }
    }
}

private struct CardShadow: ViewModifier {
    let variant: CardVariant
    let isDark: Bool
    func body(content: Content) -> some View {
        switch variant {
        case .elevated: content.baseShadow(.md, dark: isDark)
        case .glass: content.baseShadow(.lg, dark: isDark)
        default: content
        }
    }
}
