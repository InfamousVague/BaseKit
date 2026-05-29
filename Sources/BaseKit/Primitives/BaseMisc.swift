import SwiftUI

// Smaller primitives grouped: Separator, Kbd, ColorSwatch, Skeleton,
// SegmentedControl, Slider. (ports of the matching primitives/*)

// MARK: - Separator

public struct BaseSeparator: View {
    @Environment(\.baseColors) private var colors
    private var axis: Axis = .horizontal
    public init(axis: Axis = .horizontal) { self.axis = axis }
    public var body: some View {
        Rectangle()
            .fill(colors.borderDefault)
            .frame(width: axis == .vertical ? 1 : nil,
                   height: axis == .horizontal ? 1 : nil)
    }
}

// MARK: - Kbd

public struct BaseKbd: View {
    @Environment(\.baseColors) private var colors
    private let keys: String
    public init(_ keys: String) { self.keys = keys }
    public var body: some View {
        Text(keys)
            .font(BaseFont.mono(size: TypeScale.xs.size, weight: .medium))
            .foregroundStyle(colors.textSecondary)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(colors.bgElevated)
            .clipShape(RoundedRectangle(cornerRadius: Radius.sm, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: Radius.sm, style: .continuous)
                    .strokeBorder(colors.borderStrong, lineWidth: 1)
            )
    }
}

// MARK: - ColorSwatch

public struct BaseColorSwatch: View {
    @Environment(\.baseColors) private var colors
    private let color: Color
    private let label: String?
    private var size: CGFloat = 40
    public init(_ color: Color, label: String? = nil) { self.color = color; self.label = label }
    public var body: some View {
        VStack(spacing: 4) {
            RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                .fill(color)
                .frame(width: size, height: size)
                .overlay(
                    RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                        .strokeBorder(colors.borderDefault, lineWidth: 1)
                )
            if let label {
                Text(label)
                    .font(BaseFont.mono(size: 9, weight: .regular))
                    .foregroundStyle(colors.textTertiary)
            }
        }
    }
    public func size(_ s: CGFloat) -> BaseColorSwatch { var c = self; c.size = s; return c }
}

// MARK: - Skeleton

public struct BaseSkeleton: View {
    @Environment(\.baseColors) private var colors
    @State private var shimmer = false
    private var width: CGFloat? = nil
    private var height: CGFloat = 16
    private var radius: CGFloat = Radius.sm
    public init(width: CGFloat? = nil, height: CGFloat = 16) {
        self.width = width; self.height = height
    }
    public var body: some View {
        RoundedRectangle(cornerRadius: radius, style: .continuous)
            .fill(colors.skeleton)
            .overlay(
                LinearGradient(colors: [.clear, colors.skeletonShimmer.opacity(0.5), .clear],
                               startPoint: .leading, endPoint: .trailing)
                    .offset(x: shimmer ? 200 : -200)
                    .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
            )
            .frame(width: width, height: height)
            .onAppear {
                withAnimation(.linear(duration: 1.2).repeatForever(autoreverses: false)) {
                    shimmer = true
                }
            }
    }
    public func radius(_ r: CGFloat) -> BaseSkeleton { var c = self; c.radius = r; return c }
}

// MARK: - SegmentedControl

public struct BaseSegmentedControl<T: Hashable>: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    @Binding private var selection: T
    private let options: [(value: T, label: String)]

    public init(selection: Binding<T>, options: [(value: T, label: String)]) {
        self._selection = selection
        self.options = options
    }

    public var body: some View {
        HStack(spacing: 2) {
            ForEach(options, id: \.value) { opt in
                Button {
                    selection = opt.value
                } label: {
                    Text(opt.label)
                        .font(BaseFont.sans(size: TypeScale.sm.size, weight: .medium))
                        .foregroundStyle(selection == opt.value ? colors.textPrimary : colors.textSecondary)
                        .padding(.horizontal, Spacing.sp3)
                        .padding(.vertical, Spacing.sp2)
                        .frame(maxWidth: .infinity)
                        .background(selection == opt.value ? colors.bgElevated : .clear)
                        .clipShape(RoundedRectangle(cornerRadius: (Radius.sm) * radiusScale, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(3)
        .background(colors.bgInset)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md * radiusScale, style: .continuous))
        .animation(Transition.fast, value: selection)
    }
}

// MARK: - Slider

public struct BaseSlider: View {
    @Environment(\.baseColors) private var colors
    @Binding private var value: Double
    private let range: ClosedRange<Double>

    public init(value: Binding<Double>, in range: ClosedRange<Double> = 0...1) {
        self._value = value
        self.range = range
    }

    public var body: some View {
        GeometryReader { geo in
            let pct = (value - range.lowerBound) / (range.upperBound - range.lowerBound)
            ZStack(alignment: .leading) {
                Capsule().fill(colors.bgInset).frame(height: 6)
                Capsule().fill(colors.accent).frame(width: geo.size.width * pct, height: 6)
                Circle()
                    .fill(colors.accentForeground)
                    .frame(width: 18, height: 18)
                    .baseShadow(.sm, dark: false)
                    .overlay(Circle().strokeBorder(colors.borderStrong, lineWidth: 0.5))
                    .offset(x: geo.size.width * pct - 9)
                    .gesture(
                        DragGesture(minimumDistance: 0).onChanged { g in
                            let p = min(max(g.location.x / geo.size.width, 0), 1)
                            value = range.lowerBound + p * (range.upperBound - range.lowerBound)
                        }
                    )
            }
        }
        .frame(height: 18)
    }
}
