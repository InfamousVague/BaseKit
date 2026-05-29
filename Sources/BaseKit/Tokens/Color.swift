import SwiftUI

// ---------------------------------------------------------------------------
// Base Color System (port of tokens/color.ts)
//
// Philosophy: Monochrome-first, colors-when-needed. The gray ramp is the
// backbone — 12 steps tuned for dark-mode elevation. Chromatic ramps exist
// for status/intent and occasional accent use.
//
// Steps: 1 (lightest tint / deepest dark, per ramp) → 12.
// ---------------------------------------------------------------------------

/// A 12-step color ramp. Step 1 is the deepest dark tint, step 12 the
/// lightest — matching the TS ramps exactly.
public struct ColorRamp: Sendable {
    public let steps: [Color]   // index 0 == step 1

    public init(_ hexes: [String]) {
        precondition(hexes.count == 12, "A Base color ramp has exactly 12 steps")
        self.steps = hexes.map { Color(hex: $0) }
    }

    /// 1-based subscript to read like the TS tokens (`gray[6]`).
    public subscript(_ step: Int) -> Color {
        steps[min(max(step, 1), 12) - 1]
    }
}

public enum BaseColors {
    // GRAY — pure neutral, the entire UI lives here.
    public static let gray = ColorRamp([
        "#09090B", "#111113", "#19191D", "#222225", "#2E2E32", "#3E3E44",
        "#54545C", "#70707C", "#9B9BA7", "#B4B4BE", "#ECECEF", "#FAFAFA",
    ])

    // ACCENT — default indigo. Focus rings, primary buttons, links.
    public static let accent = ColorRamp([
        "#0D0F1A", "#141726", "#1C2240", "#253066", "#3B4EAB", "#5B6BD6",
        "#7B8AE4", "#9BA6ED", "#BCC3F4", "#DDE0FA", "#EDEEFB", "#F6F6FD",
    ])

    public static let blue = ColorRamp([
        "#0B1120", "#0F1A33", "#142752", "#1A3A7A", "#2558B5", "#3B82F6",
        "#60A5FA", "#93C5FD", "#BFDBFE", "#DBEAFE", "#EFF6FF", "#F8FAFF",
    ])

    public static let red = ColorRamp([
        "#1A0B0B", "#2D1010", "#4C1717", "#7A2020", "#B52525", "#EF4444",
        "#F87171", "#FCA5A5", "#FECACA", "#FEE2E2", "#FEF2F2", "#FFFBFB",
    ])

    public static let amber = ColorRamp([
        "#1A150B", "#2D2210", "#4C3A17", "#7A5F20", "#B58B25", "#F59E0B",
        "#FBBF24", "#FCD34D", "#FDE68A", "#FEF3C7", "#FFFBEB", "#FFFDF5",
    ])

    public static let green = ColorRamp([
        "#0B1A10", "#102D17", "#174C25", "#1E7A36", "#22B54A", "#22C55E",
        "#4ADE80", "#86EFAC", "#BBF7D0", "#DCFCE7", "#F0FDF4", "#F8FEF9",
    ])

    public static let teal = ColorRamp([
        "#0B1A18", "#0F2D28", "#144C43", "#1A7A6A", "#20B59E", "#14B8A6",
        "#2DD4BF", "#5EEAD4", "#99F6E4", "#CCFBF1", "#F0FDFA", "#F8FEFD",
    ])

    public static let purple = ColorRamp([
        "#13091A", "#1E0F2D", "#31174C", "#4E207A", "#7425B5", "#A855F7",
        "#C084FC", "#D8B4FE", "#E9D5FF", "#F3E8FF", "#FAF5FF", "#FDFBFF",
    ])

    public static let pink = ColorRamp([
        "#1A0B13", "#2D0F1E", "#4C1731", "#7A204E", "#B52574", "#EC4899",
        "#F472B6", "#F9A8D4", "#FBCFE8", "#FCE7F3", "#FDF2F8", "#FEFBFD",
    ])

    /// Named ramps, for the gallery's token browser.
    public static let ramps: [(name: String, ramp: ColorRamp)] = [
        ("gray", gray), ("accent", accent), ("blue", blue), ("red", red),
        ("amber", amber), ("green", green), ("teal", teal),
        ("purple", purple), ("pink", pink),
    ]
}

// ---------------------------------------------------------------------------
// STATUS COLORS — each intent: subtle (bg tint), base (fill), bold (text)
// ---------------------------------------------------------------------------

public enum StatusIntent: String, CaseIterable, Sendable {
    case error, warning, success, info, neutral
}

public struct StatusTriplet: Sendable {
    public let subtle: Color
    public let base: Color
    public let bold: Color
}

public enum StatusColors {
    public static let error = StatusTriplet(subtle: BaseColors.red[11],   base: BaseColors.red[6],   bold: BaseColors.red[5])
    public static let warning = StatusTriplet(subtle: BaseColors.amber[11], base: BaseColors.amber[6], bold: BaseColors.amber[5])
    public static let success = StatusTriplet(subtle: BaseColors.green[11], base: BaseColors.green[6], bold: BaseColors.green[5])
    public static let info = StatusTriplet(subtle: BaseColors.blue[11],  base: BaseColors.blue[6],  bold: BaseColors.blue[5])
    public static let neutral = StatusTriplet(subtle: BaseColors.gray[3], base: BaseColors.gray[7], bold: BaseColors.gray[9])

    public static func triplet(_ intent: StatusIntent) -> StatusTriplet {
        switch intent {
        case .error: return error
        case .warning: return warning
        case .success: return success
        case .info: return info
        case .neutral: return neutral
        }
    }
}

// ---------------------------------------------------------------------------
// Color(hex:) helper
// ---------------------------------------------------------------------------

public extension Color {
    /// Parses "#RRGGBB" or "#RRGGBBAA" or "rgba(r,g,b,a)".
    init(hex raw: String) {
        let s = raw.trimmingCharacters(in: .whitespaces)
        if s.hasPrefix("rgba(") || s.hasPrefix("rgb(") {
            let nums = s
                .replacingOccurrences(of: "rgba(", with: "")
                .replacingOccurrences(of: "rgb(", with: "")
                .replacingOccurrences(of: ")", with: "")
                .split(separator: ",")
                .map { $0.trimmingCharacters(in: .whitespaces) }
            let r = Double(nums[0]) ?? 0
            let g = Double(nums[1]) ?? 0
            let b = Double(nums[2]) ?? 0
            let a = nums.count > 3 ? (Double(nums[3]) ?? 1) : 1
            self = Color(.sRGB, red: r / 255, green: g / 255, blue: b / 255, opacity: a)
            return
        }
        var hex = s.hasPrefix("#") ? String(s.dropFirst()) : s
        if hex.count == 3 { hex = hex.map { "\($0)\($0)" }.joined() }
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b, a: UInt64
        switch hex.count {
        case 8: (r, g, b, a) = (int >> 24 & 0xff, int >> 16 & 0xff, int >> 8 & 0xff, int & 0xff)
        default: (r, g, b, a) = (int >> 16 & 0xff, int >> 8 & 0xff, int & 0xff, 255)
        }
        self = Color(.sRGB, red: Double(r) / 255, green: Double(g) / 255,
                     blue: Double(b) / 255, opacity: Double(a) / 255)
    }
}
