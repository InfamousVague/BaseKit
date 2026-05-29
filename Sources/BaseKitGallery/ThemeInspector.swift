import SwiftUI
import BaseKit

/// The "modify the kit" panel — live-edits the BaseTheme so every
/// component on screen re-themes instantly.
struct ThemeInspector: View {
    @Environment(BaseTheme.self) private var theme
    @Environment(\.baseColors) private var colors
    @Environment(\.baseIsDark) private var isDark

    /// The real accent base color, so each swatch reflects what it applies
    /// (mono resolves to white on dark / near-black on light).
    private func swatchColor(_ choice: AccentChoice) -> Color {
        choice.resolved(dark: isDark).base
    }

    var body: some View {
        @Bindable var theme = theme
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.sp6) {
                header

                group("Appearance") {
                    Picker("", selection: $theme.appearance) {
                        Text("System").tag(BaseAppearance.system)
                        Text("Light").tag(BaseAppearance.light)
                        Text("Dark").tag(BaseAppearance.dark)
                    }
                    .pickerStyle(.segmented)
                    .labelsHidden()
                }

                group("Accent") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 4), spacing: 8) {
                        ForEach(AccentChoice.allCases, id: \.self) { choice in
                            Button {
                                withAnimation(Transition.normal) { theme.accent = choice }
                            } label: {
                                Circle()
                                    .fill(swatchColor(choice))
                                    .frame(height: 28)
                                    .overlay(
                                        // mono swatch needs its own outline so
                                        // white-on-light stays visible.
                                        Circle().strokeBorder(colors.borderStrong, lineWidth: choice == .mono ? 1 : 0)
                                    )
                                    .overlay(
                                        Circle().strokeBorder(
                                            theme.accent == choice ? colors.accent : .clear,
                                            lineWidth: 2).padding(-3)
                                    )
                            }
                            .buttonStyle(.plain)
                            .help(choice.rawValue.capitalized)
                        }
                    }
                }

                group("Radius scale — \(scalePct(theme.radiusScale))") {
                    Slider(value: $theme.radiusScale, in: 0...2)
                        .tint(colors.accent)
                }

                group("Density — \(scalePct(theme.density))") {
                    Slider(value: $theme.density, in: 0.8...1.3)
                        .tint(colors.accent)
                }

                BaseButton("Reset to defaults") {
                    withAnimation(Transition.normal) {
                        theme.appearance = .dark
                        theme.accent = .indigo
                        theme.radiusScale = 1
                        theme.density = 1
                    }
                }
                .variant(.outline)
                .fullWidth()
            }
            .padding(Spacing.sp4)
        }
    }

    private var header: some View {
        HStack {
            Image(systemName: "wand.and.stars")
                .foregroundStyle(colors.accent)
            BaseText("Theme").scale(TypeScale.lg).weight(.semibold)
            Spacer()
        }
    }

    private func group<C: View>(_ title: String, @ViewBuilder content: () -> C) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sp2) {
            BaseText(title).scale(TypeScale.xs).tone(.tertiary).weight(.semibold)
            content()
        }
    }

    private func scalePct(_ v: CGFloat) -> String { "\(Int(v * 100))%" }
}
