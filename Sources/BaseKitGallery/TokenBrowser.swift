import SwiftUI
import BaseKit

/// Browses the raw design tokens — colors, typography, spacing/radius.
struct TokenBrowser: View {
    @Environment(\.baseColors) private var colors
    let page: TokenPage

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.sp8) {
                BaseText(page.rawValue).scale(TypeScale.xxl).weight(.bold)
                switch page {
                case .colors: colorsPage
                case .typography: typographyPage
                case .spacing: spacingPage
                case .animations: AnimationsPage()
                }
            }
            .padding(Spacing.sp8)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    // MARK: Colors

    private var colorsPage: some View {
        VStack(alignment: .leading, spacing: Spacing.sp6) {
            ForEach(Array(BaseColors.ramps.enumerated()), id: \.offset) { _, entry in
                VStack(alignment: .leading, spacing: Spacing.sp2) {
                    BaseText(entry.name).scale(TypeScale.lg).weight(.semibold)
                    HStack(spacing: 4) {
                        ForEach(1...12, id: \.self) { step in
                            VStack(spacing: 4) {
                                RoundedRectangle(cornerRadius: Radius.sm, style: .continuous)
                                    .fill(entry.ramp[step])
                                    .frame(height: 44)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: Radius.sm, style: .continuous)
                                            .strokeBorder(colors.borderSubtle, lineWidth: 1)
                                    )
                                BaseText("\(step)").scale(TypeScale.xs).tone(.tertiary)
                            }
                        }
                    }
                }
            }
        }
    }

    // MARK: Typography

    private var typographyPage: some View {
        VStack(alignment: .leading, spacing: Spacing.sp6) {
            ForEach(Array(TypeScale.all.enumerated()), id: \.offset) { _, style in
                HStack(alignment: .firstTextBaseline, spacing: Spacing.sp4) {
                    BaseText(style.token).scale(TypeScale.xs).tone(.tertiary)
                        .monospaced().frame(width: 80, alignment: .leading)
                    BaseText("The quick brown fox").scale(style)
                    Spacer()
                    BaseText("\(Int(style.size))pt").scale(TypeScale.xs).tone(.tertiary).monospaced()
                }
                BaseSeparator()
            }
        }
    }

    // MARK: Spacing & Radius

    private var spacingPage: some View {
        VStack(alignment: .leading, spacing: Spacing.sp8) {
            VStack(alignment: .leading, spacing: Spacing.sp3) {
                BaseText("Spacing").scale(TypeScale.lg).weight(.semibold)
                ForEach(Array(Spacing.all.enumerated()), id: \.offset) { _, entry in
                    HStack(spacing: Spacing.sp4) {
                        BaseText(entry.name).scale(TypeScale.sm).tone(.secondary)
                            .monospaced().frame(width: 70, alignment: .leading)
                        Rectangle().fill(colors.accent).frame(width: entry.value, height: 16)
                        BaseText("\(Int(entry.value))px").scale(TypeScale.xs).tone(.tertiary).monospaced()
                    }
                }
            }
            VStack(alignment: .leading, spacing: Spacing.sp3) {
                BaseText("Radius").scale(TypeScale.lg).weight(.semibold)
                HStack(spacing: Spacing.sp4) {
                    ForEach(Array(Radius.all.enumerated()), id: \.offset) { _, entry in
                        VStack(spacing: 6) {
                            RoundedRectangle(cornerRadius: min(entry.value, 44), style: .continuous)
                                .fill(colors.accentSubtle)
                                .overlay(
                                    RoundedRectangle(cornerRadius: min(entry.value, 44), style: .continuous)
                                        .strokeBorder(colors.accent, lineWidth: 1.5)
                                )
                                .frame(width: 72, height: 72)
                            BaseText(entry.name.replacingOccurrences(of: "radius-", with: ""))
                                .scale(TypeScale.xs).tone(.tertiary)
                        }
                    }
                }
            }
        }
    }
}
