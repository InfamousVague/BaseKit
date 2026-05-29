import SwiftUI

// Toggle — an on/off switch with a pill track. (port of primitives/toggle)
public struct BaseToggle: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.isEnabled) private var isEnabled

    @Binding private var isOn: Bool
    private let label: String?
    private var size: ControlSize = .md

    public init(_ label: String? = nil, isOn: Binding<Bool>) {
        self.label = label
        self._isOn = isOn
    }

    public var body: some View {
        Button {
            isOn.toggle()
        } label: {
            HStack(spacing: Spacing.sp2) {
                ZStack(alignment: isOn ? .trailing : .leading) {
                    Capsule()
                        .fill(isOn ? colors.accent : colors.borderStrong)
                        .frame(width: trackW, height: trackH)
                    Circle()
                        .fill(isOn ? colors.accentForeground : .white)
                        .frame(width: knob, height: knob)
                        .padding(2)
                        .baseShadow(.sm, dark: false)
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
        .animation(Transition.bounce, value: isOn)
    }

    private var trackH: CGFloat { switch size { case .sm: return 18; case .md: return 24; case .lg: return 30 } }
    private var trackW: CGFloat { trackH * 1.8 }
    private var knob: CGFloat { trackH - 4 }

    public func size(_ s: ControlSize) -> BaseToggle { var c = self; c.size = s; return c }
}
