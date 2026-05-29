import SwiftUI

// Tabs — underlined tab bar with an animated indicator. (port of primitives/tabs)
public struct BaseTabs<T: Hashable>: View {
    @Environment(\.baseColors) private var colors
    @Namespace private var ns

    @Binding private var selection: T
    private let tabs: [(value: T, label: String)]

    public init(selection: Binding<T>, tabs: [(value: T, label: String)]) {
        self._selection = selection
        self.tabs = tabs
    }

    public var body: some View {
        HStack(spacing: Spacing.sp4) {
            ForEach(tabs, id: \.value) { tab in
                Button {
                    withAnimation(Transition.normal) { selection = tab.value }
                } label: {
                    VStack(spacing: Spacing.sp2) {
                        Text(tab.label)
                            .font(BaseFont.sans(size: TypeScale.sm.size, weight: .medium))
                            .foregroundStyle(selection == tab.value ? colors.textPrimary : colors.textSecondary)
                        ZStack {
                            Capsule().fill(.clear).frame(height: 2)
                            if selection == tab.value {
                                Capsule().fill(colors.accent).frame(height: 2)
                                    .matchedGeometryEffect(id: "tab", in: ns)
                            }
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .overlay(alignment: .bottom) {
            Rectangle().fill(colors.borderDefault).frame(height: 1)
        }
    }
}
