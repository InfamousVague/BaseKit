import SwiftUI

// Avatar — circular identity token with image / initials / fallback.
// (port of primitives/avatar)
public struct BaseAvatar: View {
    @Environment(\.baseColors) private var colors

    private let initials: String
    private var size: CGFloat = 40
    private var systemImage: String? = nil
    private var status: StatusIntent? = nil

    public init(initials: String) { self.initials = initials }
    public init(systemImage: String) { self.initials = ""; self.systemImage = systemImage }

    public var body: some View {
        ZStack {
            Circle().fill(colors.accentSubtle)
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.system(size: size * 0.45))
                    .foregroundStyle(colors.accentText)
            } else {
                Text(initials.prefix(2).uppercased())
                    .font(BaseFont.sans(size: size * 0.4, weight: .semibold))
                    .foregroundStyle(colors.accentText)
            }
        }
        .frame(width: size, height: size)
        .overlay(alignment: .bottomTrailing) {
            if let status {
                Circle()
                    .fill(colors.status(status).base)
                    .frame(width: size * 0.28, height: size * 0.28)
                    .overlay(Circle().strokeBorder(colors.bgPrimary, lineWidth: 2))
            }
        }
    }

    public func size(_ s: CGFloat) -> BaseAvatar { var c = self; c.size = s; return c }
    public func status(_ s: StatusIntent) -> BaseAvatar { var c = self; c.status = s; return c }
}
