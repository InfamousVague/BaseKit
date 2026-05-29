import SwiftUI

// Data-display primitives: Tag, Breadcrumb, Pagination, Meter, Rating,
// Timeline, AvatarGroup, CopyButton, ListItem, Indicator, Sparkline.

// MARK: - Tag (port of primitives/tag)

public struct BaseTag: View {
    @Environment(\.baseColors) private var colors
    private let text: String
    private var intent: StatusIntent? = nil
    public init(_ text: String) { self.text = text }
    public var body: some View {
        let c: Color = intent.map { colors.status($0).bold } ?? colors.textSecondary
        let bg: Color = intent.map { colors.status($0).subtle } ?? colors.bgElevated
        Text(text)
            .font(BaseFont.sans(size: TypeScale.xs.size, weight: .medium))
            .foregroundStyle(c)
            .padding(.horizontal, Spacing.sp2)
            .padding(.vertical, 2)
            .background(bg)
            .clipShape(RoundedRectangle(cornerRadius: Radius.sm, style: .continuous))
    }
    public func intent(_ i: StatusIntent) -> BaseTag { var c = self; c.intent = i; return c }
}

// MARK: - Breadcrumb (port of primitives/breadcrumb)

public struct BaseBreadcrumb: View {
    @Environment(\.baseColors) private var colors
    private let items: [String]
    public init(_ items: [String]) { self.items = items }
    public var body: some View {
        HStack(spacing: Spacing.sp2) {
            ForEach(Array(items.enumerated()), id: \.offset) { i, item in
                Text(item)
                    .font(BaseFont.sans(size: TypeScale.sm.size, weight: i == items.count - 1 ? .medium : .regular))
                    .foregroundStyle(i == items.count - 1 ? colors.textPrimary : colors.textSecondary)
                if i < items.count - 1 {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 9))
                        .foregroundStyle(colors.textTertiary)
                }
            }
        }
    }
}

// MARK: - Pagination (port of primitives/pagination)

public struct BasePagination: View {
    @Environment(\.baseColors) private var colors
    @Binding private var page: Int
    private let total: Int
    public init(page: Binding<Int>, total: Int) { self._page = page; self.total = total }
    public var body: some View {
        HStack(spacing: Spacing.sp1) {
            arrow("chevron.left") { if page > 1 { page -= 1 } }
            ForEach(1...max(total, 1), id: \.self) { p in
                Button { page = p } label: {
                    Text("\(p)")
                        .font(BaseFont.sans(size: TypeScale.sm.size, weight: .medium))
                        .foregroundStyle(p == page ? colors.accentForeground : colors.textSecondary)
                        .frame(width: 30, height: 30)
                        .background(p == page ? colors.accent : .clear)
                        .clipShape(RoundedRectangle(cornerRadius: Radius.sm, style: .continuous))
                }
                .buttonStyle(.plain)
            }
            arrow("chevron.right") { if page < total { page += 1 } }
        }
    }
    private func arrow(_ icon: String, _ action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon).font(.system(size: 11, weight: .semibold))
                .foregroundStyle(colors.textSecondary).frame(width: 30, height: 30)
                .contentShape(Rectangle())
        }.buttonStyle(.plain)
    }
}

// MARK: - Meter (port of primitives/meter)

public struct BaseMeter: View {
    @Environment(\.baseColors) private var colors
    private let value: Double
    private let label: String?
    public init(value: Double, label: String? = nil) { self.value = min(max(value, 0), 1); self.label = label }
    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if let label {
                HStack {
                    Text(label).font(BaseFont.sans(size: TypeScale.xs.size, weight: .regular))
                        .foregroundStyle(colors.textSecondary)
                    Spacer()
                    Text("\(Int(value * 100))%").font(BaseFont.mono(size: TypeScale.xs.size, weight: .medium))
                        .foregroundStyle(colors.textTertiary)
                }
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(colors.bgInset)
                    Capsule().fill(meterColor).frame(width: geo.size.width * value)
                }
            }.frame(height: 6)
        }
    }
    private var meterColor: Color {
        if value > 0.85 { return colors.error }
        if value > 0.6 { return colors.warning }
        return colors.success
    }
}

// MARK: - Rating (port of primitives/rating)

public struct BaseRating: View {
    @Environment(\.baseColors) private var colors
    @Binding private var value: Int
    private let max: Int
    public init(value: Binding<Int>, max: Int = 5) { self._value = value; self.max = max }
    public var body: some View {
        HStack(spacing: 4) {
            ForEach(1...max, id: \.self) { i in
                Button { value = i } label: {
                    Image(systemName: i <= value ? "star.fill" : "star")
                        .font(.system(size: 16))
                        .foregroundStyle(i <= value ? colors.warning : colors.textTertiary)
                }.buttonStyle(.plain)
            }
        }
        .animation(Transition.fast, value: value)
    }
}

// MARK: - Timeline (port of primitives/timeline)

public struct BaseTimeline: View {
    @Environment(\.baseColors) private var colors
    private let items: [(title: String, detail: String)]
    public init(_ items: [(title: String, detail: String)]) { self.items = items }
    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.offset) { i, item in
                HStack(alignment: .top, spacing: Spacing.sp3) {
                    VStack(spacing: 0) {
                        Circle().fill(colors.accent).frame(width: 10, height: 10)
                        if i < items.count - 1 {
                            Rectangle().fill(colors.borderStrong).frame(width: 2).frame(maxHeight: .infinity)
                        }
                    }.frame(width: 10)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.title).font(BaseFont.sans(size: TypeScale.sm.size, weight: .semibold))
                            .foregroundStyle(colors.textPrimary)
                        Text(item.detail).font(BaseFont.sans(size: TypeScale.sm.size, weight: .regular))
                            .foregroundStyle(colors.textSecondary)
                    }.padding(.bottom, Spacing.sp4)
                }
            }
        }
    }
}

// MARK: - AvatarGroup (port of primitives/avatar-group)

public struct BaseAvatarGroup: View {
    private let initials: [String]
    private var size: CGFloat = 36
    public init(_ initials: [String]) { self.initials = initials }
    public var body: some View {
        HStack(spacing: -size * 0.3) {
            ForEach(Array(initials.prefix(5).enumerated()), id: \.offset) { _, init_ in
                BaseAvatar(initials: init_).size(size)
                    .overlay(Circle().strokeBorder(Color(hex: "#FAFAFA").opacity(0.001), lineWidth: 0))
            }
        }
    }
    public func size(_ s: CGFloat) -> BaseAvatarGroup { var c = self; c.size = s; return c }
}

// MARK: - CopyButton (port of primitives/copy-button)

public struct BaseCopyButton: View {
    @Environment(\.baseColors) private var colors
    private let value: String
    @State private var copied = false
    public init(_ value: String) { self.value = value }
    public var body: some View {
        Button {
            #if canImport(AppKit)
            NSPasteboard.general.clearContents()
            NSPasteboard.general.setString(value, forType: .string)
            #endif
            copied = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) { copied = false }
        } label: {
            HStack(spacing: Spacing.sp1 + 2) {
                Image(systemName: copied ? "checkmark" : "doc.on.doc")
                Text(copied ? "Copied" : "Copy")
            }
            .font(BaseFont.sans(size: TypeScale.sm.size, weight: .medium))
            .foregroundStyle(copied ? colors.success : colors.textSecondary)
        }
        .buttonStyle(.plain)
        .animation(Transition.fast, value: copied)
    }
}

// MARK: - ListItem (port of primitives/list-item)

public struct BaseListItem: View {
    @Environment(\.baseColors) private var colors
    private let title: String
    private var subtitle: String? = nil
    private var icon: String? = nil
    private var trailing: String? = nil
    public init(_ title: String) { self.title = title }
    public var body: some View {
        HStack(spacing: Spacing.sp3) {
            if let icon {
                Image(systemName: icon).font(.system(size: 16)).foregroundStyle(colors.textSecondary)
                    .frame(width: 24)
            }
            VStack(alignment: .leading, spacing: 1) {
                Text(title).font(BaseFont.sans(size: TypeScale.base.size, weight: .medium))
                    .foregroundStyle(colors.textPrimary)
                if let subtitle {
                    Text(subtitle).font(BaseFont.sans(size: TypeScale.sm.size, weight: .regular))
                        .foregroundStyle(colors.textSecondary)
                }
            }
            Spacer()
            if let trailing {
                Text(trailing).font(BaseFont.sans(size: TypeScale.sm.size, weight: .regular))
                    .foregroundStyle(colors.textTertiary)
            }
        }
        .padding(.horizontal, Spacing.sp3)
        .padding(.vertical, Spacing.sp2 + 2)
    }
    public func subtitle(_ s: String) -> BaseListItem { var c = self; c.subtitle = s; return c }
    public func icon(_ s: String) -> BaseListItem { var c = self; c.icon = s; return c }
    public func trailing(_ s: String) -> BaseListItem { var c = self; c.trailing = s; return c }
}

// MARK: - Indicator / status dot (port of primitives/indicator + beacon)

public struct BaseIndicator: View {
    @Environment(\.baseColors) private var colors
    private let intent: StatusIntent
    private var pulsing: Bool = false
    public init(_ intent: StatusIntent = .success) { self.intent = intent }
    public var body: some View {
        let c = colors.status(intent).base
        ZStack {
            if pulsing { Circle().fill(c).basePing() }
            Circle().fill(c).frame(width: 10, height: 10)
        }.frame(width: 10, height: 10)
    }
    public func pulsing(_ on: Bool = true) -> BaseIndicator { var c = self; c.pulsing = on; return c }
}

// MARK: - Sparkline (port of primitives/sparkline)

public struct BaseSparkline: View {
    @Environment(\.baseColors) private var colors
    private let data: [Double]
    private var width: CGFloat = 120
    private var height: CGFloat = 36
    public init(_ data: [Double]) { self.data = data }
    public var body: some View {
        GeometryReader { geo in
            let pts = points(in: geo.size)
            ZStack {
                Path { p in
                    guard let first = pts.first else { return }
                    p.move(to: first); pts.dropFirst().forEach { p.addLine(to: $0) }
                }.stroke(colors.accent, style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
                Path { p in
                    guard let first = pts.first else { return }
                    p.move(to: CGPoint(x: first.x, y: geo.size.height))
                    p.addLine(to: first); pts.dropFirst().forEach { p.addLine(to: $0) }
                    if let last = pts.last { p.addLine(to: CGPoint(x: last.x, y: geo.size.height)) }
                    p.closeSubpath()
                }.fill(colors.accent.opacity(0.12))
            }
        }
        .frame(width: width, height: height)
    }
    private func points(in size: CGSize) -> [CGPoint] {
        guard data.count > 1, let lo = data.min(), let hi = data.max(), hi > lo else { return [] }
        return data.enumerated().map { i, v in
            CGPoint(x: size.width * CGFloat(i) / CGFloat(data.count - 1),
                    y: size.height * (1 - CGFloat((v - lo) / (hi - lo))))
        }
    }
    public func size(width: CGFloat, height: CGFloat) -> BaseSparkline {
        var c = self; c.width = width; c.height = height; return c
    }
}
