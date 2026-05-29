import SwiftUI

// Input — text input with sizes, icon slots, clearable, states.
// (port of primitives/input)

public struct BaseInput: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    @Environment(\.baseDensity) private var density
    @Environment(\.isEnabled) private var isEnabled
    @FocusState private var focused: Bool

    @Binding private var text: String
    private let placeholder: String
    private var size: ControlSize = .md
    private var iconLeft: String? = nil
    private var clearable = false
    private var invalid = false
    private var secure = false

    public init(_ placeholder: String = "", text: Binding<String>) {
        self.placeholder = placeholder
        self._text = text
    }

    public var body: some View {
        HStack(spacing: Spacing.sp2) {
            if let iconLeft {
                Image(systemName: iconLeft)
                    .font(.system(size: size.font.size))
                    .foregroundStyle(colors.textTertiary)
            }
            Group {
                if secure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                }
            }
            .textFieldStyle(.plain)
            .font(BaseFont.sans(size: size.font.size, weight: .regular))
            .foregroundStyle(colors.textPrimary)
            .focused($focused)
            if clearable && !text.isEmpty {
                Button { text = "" } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(colors.textTertiary)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, size.hPadding)
        .frame(height: size.height * density)
        .background(colors.bgInset.opacity(isEnabled ? 0.001 : 0).overlay(colors.bgSecondary))
        .clipShape(RoundedRectangle(cornerRadius: corner, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: corner, style: .continuous)
                .strokeBorder(borderColor, lineWidth: focused ? 2 : 1)
        )
        .opacity(isEnabled ? 1 : 0.55)
        .animation(Transition.fast, value: focused)
    }

    private var corner: CGFloat { size.sizeRadius * radiusScale }
    private var borderColor: Color {
        if invalid { return colors.error }
        if focused { return colors.accent }
        return colors.borderDefault
    }

    // Chainable modifiers.
    public func size(_ s: ControlSize) -> BaseInput { var c = self; c.size = s; return c }
    public func iconLeft(_ systemName: String) -> BaseInput { var c = self; c.iconLeft = systemName; return c }
    public func clearable(_ on: Bool = true) -> BaseInput { var c = self; c.clearable = on; return c }
    public func invalid(_ on: Bool = true) -> BaseInput { var c = self; c.invalid = on; return c }
    public func secure(_ on: Bool = true) -> BaseInput { var c = self; c.secure = on; return c }
}
