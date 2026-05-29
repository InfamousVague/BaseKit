import SwiftUI

// Textarea — multi-line text input. (port of primitives/textarea)
public struct BaseTextarea: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    @FocusState private var focused: Bool

    @Binding private var text: String
    private let placeholder: String
    private var minHeight: CGFloat = 96

    public init(_ placeholder: String = "", text: Binding<String>) {
        self.placeholder = placeholder
        self._text = text
    }

    public var body: some View {
        ZStack(alignment: .topLeading) {
            if text.isEmpty {
                Text(placeholder)
                    .font(BaseFont.sans(size: TypeScale.base.size, weight: .regular))
                    .foregroundStyle(colors.textTertiary)
                    .padding(.horizontal, Spacing.sp3 + 1)
                    .padding(.vertical, Spacing.sp2 + 2)
                    .allowsHitTesting(false)
            }
            TextEditor(text: $text)
                .font(BaseFont.sans(size: TypeScale.base.size, weight: .regular))
                .foregroundStyle(colors.textPrimary)
                .scrollContentBackground(.hidden)
                .padding(.horizontal, Spacing.sp3 - 2)
                .padding(.vertical, Spacing.sp2)
                .focused($focused)
        }
        .frame(minHeight: minHeight, alignment: .topLeading)
        .background(colors.bgSecondary)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md * radiusScale, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.md * radiusScale, style: .continuous)
                .strokeBorder(focused ? colors.accent : colors.borderDefault, lineWidth: focused ? 2 : 1)
        )
        .animation(Transition.fast, value: focused)
    }

    public func minHeight(_ h: CGFloat) -> BaseTextarea { var c = self; c.minHeight = h; return c }
}
