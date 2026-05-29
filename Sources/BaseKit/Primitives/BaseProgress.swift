import SwiftUI

// Progress — determinate linear bar. (port of primitives/progress)
public struct BaseProgress: View {
    @Environment(\.baseColors) private var colors

    private let value: Double   // 0...1
    private var height: CGFloat = 8
    private var intent: StatusIntent? = nil

    public init(value: Double) { self.value = min(max(value, 0), 1) }

    public var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(colors.bgInset)
                Capsule()
                    .fill(fill)
                    .frame(width: geo.size.width * value)
            }
        }
        .frame(height: height)
        .animation(Transition.normal, value: value)
    }

    private var fill: Color {
        if let intent { return colors.status(intent).base }
        return colors.accent
    }

    public func height(_ h: CGFloat) -> BaseProgress { var c = self; c.height = h; return c }
    public func intent(_ i: StatusIntent) -> BaseProgress { var c = self; c.intent = i; return c }
}

// CircularProgress — determinate ring. (port of primitives/circular-progress)
public struct BaseCircularProgress: View {
    @Environment(\.baseColors) private var colors

    private let value: Double
    private var size: CGFloat = 48
    private var lineWidth: CGFloat = 5

    public init(value: Double) { self.value = min(max(value, 0), 1) }

    public var body: some View {
        ZStack {
            Circle().stroke(colors.bgInset, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: value)
                .stroke(colors.accent, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text("\(Int(value * 100))%")
                .font(BaseFont.sans(size: size * 0.22, weight: .semibold))
                .foregroundStyle(colors.textPrimary)
        }
        .frame(width: size, height: size)
        .animation(Transition.normal, value: value)
    }

    public func size(_ s: CGFloat) -> BaseCircularProgress { var c = self; c.size = s; return c }
    public func lineWidth(_ w: CGFloat) -> BaseCircularProgress { var c = self; c.lineWidth = w; return c }
}
