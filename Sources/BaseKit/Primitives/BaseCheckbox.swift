import SwiftUI

// Checkbox — boolean toggle with a label. (port of primitives/checkbox)
public struct BaseCheckbox: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    @Environment(\.isEnabled) private var isEnabled

    @Binding private var isOn: Bool
    private let label: String?

    public init(_ label: String? = nil, isOn: Binding<Bool>) {
        self.label = label
        self._isOn = isOn
    }

    public var body: some View {
        Button {
            isOn.toggle()
        } label: {
            HStack(spacing: Spacing.sp2) {
                RoundedRectangle(cornerRadius: Radius.sm * radiusScale, style: .continuous)
                    .fill(isOn ? colors.accent : .clear)
                    .frame(width: 18, height: 18)
                    .overlay(
                        RoundedRectangle(cornerRadius: Radius.sm * radiusScale, style: .continuous)
                            .strokeBorder(isOn ? colors.accent : colors.borderStrong, lineWidth: 1.5)
                    )
                    .overlay {
                        if isOn {
                            Image(systemName: "checkmark")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(colors.accentForeground)
                        }
                    }
                if let label {
                    Text(label)
                        .font(BaseFont.sans(size: TypeScale.sm.size, weight: .regular))
                        .foregroundStyle(colors.textPrimary)
                }
            }
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.55)
        .animation(Transition.fast, value: isOn)
    }
}
