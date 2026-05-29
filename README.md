# BaseKit

A Swift/SwiftUI port of the [`@mattmattmattmatt/base`](../base) design system —
the same monochrome-first, glassmorphism, single-accent language, for native
Swift projects. It mirrors Base's **token architecture** and **primitive
vocabulary** so a component looks and behaves the same whether it's rendered by
React + CSS variables or SwiftUI.

```
swift build                 # build the library + gallery
swift run BaseKitGallery     # launch the browser/playground app
```

## Architecture mirror

| Base (TS/CSS)              | BaseKit (Swift)                              |
| -------------------------- | -------------------------------------------- |
| `tokens/color.ts`          | `Tokens/Color.swift` (`BaseColors`, `ColorRamp`, `StatusColors`) |
| `colorSemantic` light/dark | `Tokens/Semantic.swift` (`SemanticColors.light/dark(accent:)`)   |
| `tokens/spacing.ts`        | `Tokens/Spacing.swift` (`Spacing`)           |
| `tokens/radius.ts`         | `Tokens/Radius.swift` (`Radius`, `Shape`)    |
| `tokens/typography.ts`     | `Tokens/Typography.swift` (`TypeScale`, `BaseFont`, `FontWeight`) |
| `tokens/elevation.ts`      | `Tokens/Elevation.swift` (`Elevation`)       |
| `tokens/animation.ts`      | `Tokens/AnimationTokens.swift` (`Duration`, `Easing`, `AnimationType`) |
| `tokens/glass.ts`          | `Tokens/Glass.swift` (`Glass`)               |
| `:root` / `[data-theme]`   | `Core/BaseTheme.swift` — `@Observable` theme + `.baseTheme()` env |
| each primitive's `meta.ts` | `Core/Registry.swift` (`ComponentRegistry`)  |
| `primitives/<name>`        | `Primitives/Base<Name>.swift`                |

## Theming ("modify the kit")

`BaseTheme` is an `@Observable` you put in the environment via `.baseTheme(theme)`.
It resolves the semantic token set for the active appearance and exposes the
live knobs the gallery edits: **appearance** (system/light/dark), **accent**
(swap the single accent ramp), **radius scale**, and **density**. Components read
`@Environment(\.baseColors)` etc., so changing any knob re-themes everything
on screen instantly.

```swift
import BaseKit

@main struct MyApp: App {
    @State private var theme = BaseTheme()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .baseTheme(theme)
                .preferredColorScheme(theme.preferredColorScheme)
        }
    }
}

// In a view:
BaseButton("Save") { save() }.variant(.primary).size(.lg)
BaseBadge("New").variant(.accent).pill()
BaseCard(variant: .glass) { ... }
```

## Primitives included

Actions: Button, Toggle, SegmentedControl ·
Forms: Input, Checkbox, Radio, Slider ·
Typography: Text, Kbd ·
Data display: Badge, Chip, Avatar, ColorSwatch ·
Feedback: Alert, Spinner, Progress (linear + circular), Skeleton ·
Layout: Card, Separator.

This is a representative set spanning every category, built on the complete
token + theme layer so the remaining Base primitives drop in against the same
foundation.

## Gallery app

`BaseKitGallery` is the "browse + modify" surface (the Swift analogue of Base's
React docs site): a sidebar of Foundations (color ramps, type scale, spacing/
radius) + components by category, a per-component playground with live prop
controls, and a theme inspector that live-edits appearance / accent / radius /
density.
