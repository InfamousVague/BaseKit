import SwiftUI

// Radio group — single choice among options. (port of primitives/radio)
public struct BaseRadioGroup<T: Hashable>: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.isEnabled) private var isEnabled

    @Binding private var selection: T
    private let options: [(value: T, label: String)]
    private var axis: Axis = .vertical

    public init(selection: Binding<T>, options: [(value: T, label: String)]) {
        self._selection = selection
        self.options = options
    }

    public var body: some View {
        let layout = axis == .vertical
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: Spacing.sp2))
            : AnyLayout(HStackLayout(spacing: Spacing.sp4))
        layout {
            ForEach(options, id: \.value) { opt in
                Button {
                    selection = opt.value
                } label: {
                    HStack(spacing: Spacing.sp2) {
                        ZStack {
                            Circle()
                                .strokeBorder(selected(opt.value) ? colors.accent : colors.borderStrong, lineWidth: 1.5)
                                .frame(width: 18, height: 18)
                            if selected(opt.value) {
                                Circle().fill(colors.accent).frame(width: 10, height: 10)
                            }
                        }
                        Text(opt.label)
                            .font(BaseFont.sans(size: TypeScale.sm.size, weight: .regular))
                            .foregroundStyle(colors.textPrimary)
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.55)
        .animation(Transition.fast, value: selection)
    }

    private func selected(_ v: T) -> Bool { v == selection }

    public func axis(_ a: Axis) -> BaseRadioGroup { var c = self; c.axis = a; return c }
}
