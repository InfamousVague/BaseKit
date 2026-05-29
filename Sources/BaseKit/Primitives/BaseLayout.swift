import SwiftUI

// Layout primitives (ports of stack, grid, container, spacer, center, box).

/// Stack — token-spaced VStack/HStack. (port of primitives/stack)
public struct BaseStack<Content: View>: View {
    private let axis: Axis
    private let spacing: CGFloat
    private let alignment: Alignment
    private let content: Content

    public init(_ axis: Axis = .vertical,
                spacing: CGFloat = Spacing.sp3,
                alignment: Alignment = .center,
                @ViewBuilder content: () -> Content) {
        self.axis = axis
        self.spacing = spacing
        self.alignment = alignment
        self.content = content()
    }

    public var body: some View {
        if axis == .vertical {
            VStack(alignment: alignment.horizontal, spacing: spacing) { content }
        } else {
            HStack(alignment: alignment.vertical, spacing: spacing) { content }
        }
    }
}

/// Grid — token-gapped adaptive grid. (port of primitives/grid)
public struct BaseGrid<Content: View>: View {
    private let minItemWidth: CGFloat
    private let spacing: CGFloat
    private let content: Content

    public init(minItemWidth: CGFloat = 160,
                spacing: CGFloat = Spacing.sp3,
                @ViewBuilder content: () -> Content) {
        self.minItemWidth = minItemWidth
        self.spacing = spacing
        self.content = content()
    }

    public var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: minItemWidth), spacing: spacing)],
                  spacing: spacing) { content }
    }
}

/// Container — max-width, horizontally-centered content well. (port of primitives/container)
public struct BaseContainer<Content: View>: View {
    private let maxWidth: CGFloat
    private let content: Content
    public init(maxWidth: CGFloat = 1100, @ViewBuilder content: () -> Content) {
        self.maxWidth = maxWidth
        self.content = content()
    }
    public var body: some View {
        content.frame(maxWidth: maxWidth).frame(maxWidth: .infinity)
    }
}

/// Center — centers its content both axes. (port of primitives/center)
public struct BaseCenter<Content: View>: View {
    private let content: Content
    public init(@ViewBuilder content: () -> Content) { self.content = content() }
    public var body: some View {
        content.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
}

/// Spacer — a fixed token-sized gap. (port of primitives/spacer)
public struct BaseSpacer: View {
    private let size: CGFloat
    public init(_ size: CGFloat = Spacing.sp4) { self.size = size }
    public var body: some View { Color.clear.frame(width: size, height: size) }
}

/// Box — a padded surface with optional background + radius. (port of primitives/box)
public struct BaseBox<Content: View>: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    private let padding: CGFloat
    private let filled: Bool
    private let content: Content
    public init(padding: CGFloat = Spacing.sp4, filled: Bool = false,
                @ViewBuilder content: () -> Content) {
        self.padding = padding; self.filled = filled; self.content = content()
    }
    public var body: some View {
        content
            .padding(padding)
            .background(filled ? colors.bgElevated : .clear)
            .clipShape(RoundedRectangle(cornerRadius: Radius.md * radiusScale, style: .continuous))
    }
}
