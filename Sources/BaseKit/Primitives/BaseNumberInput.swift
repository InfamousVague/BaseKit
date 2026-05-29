import SwiftUI

// NumberInput / Stepper — numeric value with increment/decrement.
// (port of primitives/number-input + stepper)
public struct BaseNumberInput: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    @Environment(\.baseDensity) private var density

    @Binding private var value: Int
    private var range: ClosedRange<Int> = 0...100
    private var step: Int = 1
    private var size: ControlSize = .md

    public init(value: Binding<Int>) { self._value = value }

    public var body: some View {
        HStack(spacing: 0) {
            stepButton("minus") { value = max(range.lowerBound, value - step) }
            Text("\(value)")
                .font(BaseFont.mono(size: size.font.size, weight: .medium))
                .foregroundStyle(colors.textPrimary)
                .frame(minWidth: 44)
                .frame(maxHeight: .infinity)
            stepButton("plus") { value = min(range.upperBound, value + step) }
        }
        .frame(height: size.height * density)
        .background(colors.bgSecondary)
        .clipShape(RoundedRectangle(cornerRadius: size.sizeRadius * radiusScale, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: size.sizeRadius * radiusScale, style: .continuous)
                .strokeBorder(colors.borderDefault, lineWidth: 1)
        )
    }

    private func stepButton(_ icon: String, _ action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: size.font.size * 0.9, weight: .semibold))
                .foregroundStyle(colors.textSecondary)
                .frame(width: size.height * density, height: size.height * density)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    public func range(_ r: ClosedRange<Int>) -> BaseNumberInput { var c = self; c.range = r; return c }
    public func step(_ s: Int) -> BaseNumberInput { var c = self; c.step = s; return c }
    public func size(_ s: ControlSize) -> BaseNumberInput { var c = self; c.size = s; return c }
}
