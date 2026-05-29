import SwiftUI

// Overlay + disclosure primitives: Tooltip, Popover, Dialog, Sheet,
// Collapsible, Toast.

// MARK: - Tooltip (port of primitives/tooltip)

public extension View {
    /// Base tooltip — uses the native help tip plus a styled hover overlay.
    func baseTooltip(_ text: String) -> some View {
        modifier(BaseTooltipModifier(text: text))
    }
}

private struct BaseTooltipModifier: ViewModifier {
    @Environment(\.baseColors) private var colors
    let text: String
    @State private var hovering = false
    func body(content: Content) -> some View {
        content
            .onHover { hovering = $0 }
            .overlay(alignment: .top) {
                if hovering {
                    Text(text)
                        .font(BaseFont.sans(size: TypeScale.xs.size, weight: .medium))
                        .foregroundStyle(colors.bgPrimary)
                        .padding(.horizontal, Spacing.sp2)
                        .padding(.vertical, 4)
                        .background(colors.textPrimary)
                        .clipShape(RoundedRectangle(cornerRadius: Radius.sm, style: .continuous))
                        .fixedSize()
                        .offset(y: -28)
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
            .animation(Transition.fast, value: hovering)
    }
}

// MARK: - Popover (port of primitives/popover)

public struct BasePopover<Label: View, Content: View>: View {
    @Environment(\.baseColors) private var colors
    @State private var open = false
    private let label: Label
    private let content: Content
    public init(@ViewBuilder label: () -> Label, @ViewBuilder content: () -> Content) {
        self.label = label(); self.content = content()
    }
    public var body: some View {
        Button { open.toggle() } label: { label }
            .buttonStyle(.plain)
            .popover(isPresented: $open, arrowEdge: .bottom) {
                content
                    .padding(Spacing.sp4)
                    .frame(minWidth: 180)
                    .background(colors.bgElevated)
            }
    }
}

// MARK: - Dialog (port of primitives/dialog)

public struct BaseDialog<Content: View>: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseIsDark) private var isDark
    @Binding private var isPresented: Bool
    private let title: String
    private let content: Content
    public init(_ title: String, isPresented: Binding<Bool>, @ViewBuilder content: () -> Content) {
        self.title = title; self._isPresented = isPresented; self.content = content()
    }
    public var body: some View {
        ZStack {
            if isPresented {
                Color.black.opacity(0.45).ignoresSafeArea()
                    .onTapGesture { isPresented = false }
                VStack(alignment: .leading, spacing: Spacing.sp4) {
                    HStack {
                        Text(title).font(BaseFont.sans(size: TypeScale.lg.size, weight: .semibold))
                            .foregroundStyle(colors.textPrimary)
                        Spacer()
                        Button { isPresented = false } label: {
                            Image(systemName: "xmark").foregroundStyle(colors.textTertiary)
                        }.buttonStyle(.plain)
                    }
                    content
                }
                .padding(Spacing.sp6)
                .frame(width: 360)
                .background(colors.bgElevated)
                .clipShape(RoundedRectangle(cornerRadius: Radius.lg, style: .continuous))
                .baseShadow(.lg, dark: isDark)
                .transition(.scale(scale: 0.92).combined(with: .opacity))
            }
        }
        .animation(Transition.normal, value: isPresented)
    }
}

// MARK: - Collapsible / Accordion (port of primitives/collapsible)

public struct BaseCollapsible<Content: View>: View {
    @Environment(\.baseColors) private var colors
    @State private var expanded: Bool
    private let title: String
    private let content: Content
    public init(_ title: String, expanded: Bool = false, @ViewBuilder content: () -> Content) {
        self.title = title; self._expanded = State(initialValue: expanded); self.content = content()
    }
    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(Transition.normal) { expanded.toggle() }
            } label: {
                HStack {
                    Text(title).font(BaseFont.sans(size: TypeScale.base.size, weight: .medium))
                        .foregroundStyle(colors.textPrimary)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(colors.textTertiary)
                        .rotationEffect(.degrees(expanded ? 90 : 0))
                }
                .padding(Spacing.sp3)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            if expanded {
                content
                    .padding(.horizontal, Spacing.sp3)
                    .padding(.bottom, Spacing.sp3)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .background(colors.bgSecondary)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                .strokeBorder(colors.borderDefault, lineWidth: 1)
        )
    }
}

// MARK: - Toast (port of primitives/toast)

public struct BaseToast: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseIsDark) private var isDark
    private let message: String
    private var intent: StatusIntent = .neutral
    public init(_ message: String) { self.message = message }
    public var body: some View {
        HStack(spacing: Spacing.sp3) {
            Image(systemName: icon).foregroundStyle(colors.status(intent).base)
            Text(message).font(BaseFont.sans(size: TypeScale.sm.size, weight: .medium))
                .foregroundStyle(colors.textPrimary)
        }
        .padding(.horizontal, Spacing.sp4)
        .padding(.vertical, Spacing.sp3)
        .background(colors.bgElevated)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Radius.md, style: .continuous).strokeBorder(colors.borderDefault, lineWidth: 1))
        .baseShadow(.lg, dark: isDark)
    }
    private var icon: String {
        switch intent {
        case .error: return "exclamationmark.octagon.fill"
        case .warning: return "exclamationmark.triangle.fill"
        case .success: return "checkmark.circle.fill"
        case .info: return "info.circle.fill"
        case .neutral: return "bell.fill"
        }
    }
    public func intent(_ i: StatusIntent) -> BaseToast { var c = self; c.intent = i; return c }
}
