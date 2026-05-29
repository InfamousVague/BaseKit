import SwiftUI

// Chip / Tag — compact label, optionally removable or selectable.
// (port of primitives/chip + primitives/tag)
public struct BaseChip: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale

    private let text: String
    private var selected = false
    private var icon: String? = nil
    private var onRemove: (() -> Void)? = nil

    public init(_ text: String) { self.text = text }

    public var body: some View {
        HStack(spacing: Spacing.sp1 + 2) {
            if let icon { Image(systemName: icon).font(.system(size: 11)) }
            Text(text).font(BaseFont.sans(size: TypeScale.sm.size, weight: .medium))
            if let onRemove {
                Button(action: onRemove) {
                    Image(systemName: "xmark").font(.system(size: 9, weight: .bold))
                }.buttonStyle(.plain)
            }
        }
        .foregroundStyle(selected ? colors.accentText : colors.textSecondary)
        .padding(.horizontal, Spacing.sp3)
        .padding(.vertical, Spacing.sp1 + 2)
        .background(selected ? colors.accentSubtle : colors.bgElevated)
        .clipShape(RoundedRectangle(cornerRadius: Radius.full, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.full, style: .continuous)
                .strokeBorder(selected ? colors.accent : colors.borderDefault, lineWidth: 1)
        )
        .animation(Transition.fast, value: selected)
    }

    public func selected(_ on: Bool) -> BaseChip { var c = self; c.selected = on; return c }
    public func icon(_ systemName: String) -> BaseChip { var c = self; c.icon = systemName; return c }
    public func onRemove(_ action: @escaping () -> Void) -> BaseChip { var c = self; c.onRemove = action; return c }
}
