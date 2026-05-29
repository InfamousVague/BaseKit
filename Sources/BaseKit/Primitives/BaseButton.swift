import SwiftUI

// Button — the canonical interactive element. (port of primitives/button)
// Variants: primary, secondary, ghost, outline, danger.
// Sizes: sm, md, lg. Shapes: square, default, pill.

public enum ButtonVariant: String, CaseIterable, Sendable {
    case primary, secondary, ghost, outline, danger
}

public enum ControlSize: String, CaseIterable, Sendable {
    case sm, md, lg

    /// Base control height (before density scaling).
    var height: CGFloat {
        switch self { case .sm: return 32; case .md: return 40; case .lg: return 48 }
    }
    var hPadding: CGFloat {
        switch self { case .sm: return Spacing.sp3; case .md: return Spacing.sp4; case .lg: return Spacing.sp6 }
    }
    var font: TypeStyle {
        switch self { case .sm: return TypeScale.sm; case .md: return TypeScale.base; case .lg: return TypeScale.lg }
    }
    var sizeRadius: CGFloat {
        switch self { case .sm: return Radius.sm; case .md: return Radius.md; case .lg: return Radius.lg }
    }
}

public struct BaseButton: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    @Environment(\.baseDensity) private var density
    @Environment(\.isEnabled) private var isEnabled
    @State private var hovering = false

    private let title: String
    private let action: () -> Void
    private var variant: ButtonVariant = .secondary
    private var size: ControlSize = .md
    private var shape: Shape? = nil
    private var loading = false
    private var fullWidth = false
    private var iconLeft: String? = nil
    private var iconRight: String? = nil

    public init(_ title: String, action: @escaping () -> Void = {}) {
        self.title = title
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.sp2) {
                if loading {
                    BaseSpinner(size: 16, color: fg)
                } else if let iconLeft {
                    Image(systemName: iconLeft).font(.system(size: size.font.size))
                }
                if !title.isEmpty {
                    Text(title).font(BaseFont.sans(size: size.font.size, weight: .medium))
                }
                if let iconRight, !loading {
                    Image(systemName: iconRight).font(.system(size: size.font.size))
                }
            }
            .frame(maxWidth: fullWidth ? .infinity : nil)
            .frame(height: size.height * density)
            .padding(.horizontal, size.hPadding)
            .foregroundStyle(fg)
            .background(bg)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(border, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled || loading)
        .opacity((!isEnabled || loading) ? 0.55 : 1)
        .onHover { hovering = $0 }
        .animation(Transition.fast, value: hovering)
    }

    private var cornerRadius: CGFloat {
        if let shape { return shape.radius(scale: radiusScale) }
        return size.sizeRadius * radiusScale
    }

    private var fg: Color {
        switch variant {
        case .primary: return colors.accentForeground  // contrasts the accent (mono-safe)
        case .danger: return .white
        default: return colors.textPrimary
        }
    }

    private var bg: Color {
        switch variant {
        case .primary: return hovering ? colors.accentHover : colors.accent
        case .secondary: return hovering ? colors.overlayHeavy : colors.bgElevated
        case .ghost: return hovering ? colors.overlay : .clear
        case .outline: return hovering ? colors.overlay : .clear
        case .danger: return hovering ? colors.errorBold : colors.error
        }
    }

    private var border: Color {
        switch variant {
        case .secondary: return colors.borderDefault
        case .outline: return colors.borderStrong
        default: return .clear
        }
    }

    // Chainable modifiers.
    public func variant(_ v: ButtonVariant) -> BaseButton { var c = self; c.variant = v; return c }
    public func size(_ s: ControlSize) -> BaseButton { var c = self; c.size = s; return c }
    public func shape(_ s: Shape) -> BaseButton { var c = self; c.shape = s; return c }
    public func loading(_ on: Bool) -> BaseButton { var c = self; c.loading = on; return c }
    public func fullWidth(_ on: Bool = true) -> BaseButton { var c = self; c.fullWidth = on; return c }
    public func iconLeft(_ systemName: String) -> BaseButton { var c = self; c.iconLeft = systemName; return c }
    public func iconRight(_ systemName: String) -> BaseButton { var c = self; c.iconRight = systemName; return c }
}
