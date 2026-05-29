import SwiftUI

// Alert — inline contextual message with an intent. (port of primitives/alert)
public struct BaseAlert: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale

    private let title: String
    private var message: String? = nil
    private var intent: StatusIntent = .info

    public init(_ title: String) { self.title = title }

    public var body: some View {
        let trip = colors.status(intent)
        HStack(alignment: .top, spacing: Spacing.sp3) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(trip.base)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(BaseFont.sans(size: TypeScale.sm.size, weight: .semibold))
                    .foregroundStyle(trip.bold)
                if let message {
                    Text(message)
                        .font(BaseFont.sans(size: TypeScale.sm.size, weight: .regular))
                        .foregroundStyle(colors.textSecondary)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(Spacing.sp3)
        .background(trip.subtle)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md * radiusScale, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.md * radiusScale, style: .continuous)
                .strokeBorder(trip.base.opacity(0.3), lineWidth: 1)
        )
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

    public func message(_ m: String) -> BaseAlert { var c = self; c.message = m; return c }
    public func intent(_ i: StatusIntent) -> BaseAlert { var c = self; c.intent = i; return c }
}
