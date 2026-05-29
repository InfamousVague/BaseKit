import SwiftUI

// Select — a styled dropdown. (port of primitives/select + combobox)
public struct BaseSelect<T: Hashable>: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    @Environment(\.baseDensity) private var density

    @Binding private var selection: T
    private let options: [(value: T, label: String)]
    private var size: ControlSize = .md
    private var placeholder: String = "Select…"

    public init(selection: Binding<T>, options: [(value: T, label: String)]) {
        self._selection = selection
        self.options = options
    }

    public var body: some View {
        Menu {
            ForEach(options, id: \.value) { opt in
                Button(opt.label) { selection = opt.value }
            }
        } label: {
            HStack {
                Text(currentLabel)
                    .font(BaseFont.sans(size: size.font.size, weight: .regular))
                    .foregroundStyle(colors.textPrimary)
                Spacer()
                Image(systemName: "chevron.up.chevron.down")
                    .font(.system(size: size.font.size * 0.8))
                    .foregroundStyle(colors.textTertiary)
            }
            .padding(.horizontal, size.hPadding)
            .frame(height: size.height * density)
            .background(colors.bgSecondary)
            .clipShape(RoundedRectangle(cornerRadius: size.sizeRadius * radiusScale, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: size.sizeRadius * radiusScale, style: .continuous)
                    .strokeBorder(colors.borderDefault, lineWidth: 1)
            )
        }
        .menuStyle(.borderlessButton)
        .menuIndicator(.hidden)
    }

    private var currentLabel: String {
        options.first { $0.value == selection }?.label ?? placeholder
    }

    public func size(_ s: ControlSize) -> BaseSelect { var c = self; c.size = s; return c }
}
