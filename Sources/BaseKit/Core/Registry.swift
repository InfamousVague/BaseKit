import Foundation

// Component registry — the Swift analogue of each primitive's meta.ts.
// Drives the gallery's sidebar navigation and per-component docs.

public enum ComponentCategory: String, CaseIterable, Sendable {
    case actions = "Actions"
    case forms = "Forms"
    case typography = "Typography"
    case dataDisplay = "Data Display"
    case feedback = "Feedback"
    case overlay = "Overlay"
    case layout = "Layout"
}

public enum ComponentStatus: String, Sendable {
    case stable, beta, experimental
}

public struct ComponentMeta: Identifiable, Sendable {
    public let id: String          // slug
    public let name: String
    public let category: ComponentCategory
    public let description: String
    public let status: ComponentStatus

    public init(id: String, name: String, category: ComponentCategory,
                description: String, status: ComponentStatus = .stable) {
        self.id = id; self.name = name; self.category = category
        self.description = description; self.status = status
    }
}

public enum ComponentRegistry {
    public static let all: [ComponentMeta] = [
        // Actions
        .init(id: "button", name: "Button", category: .actions,
              description: "The canonical interactive element with five variants, three sizes, and three shapes."),
        .init(id: "button-group", name: "Button Group", category: .actions,
              description: "A joined set of mutually-exclusive buttons."),
        .init(id: "toggle", name: "Toggle", category: .actions,
              description: "An on/off switch with a pill track."),
        .init(id: "segmented-control", name: "Segmented Control", category: .actions,
              description: "A row of mutually-exclusive options."),
        .init(id: "tabs", name: "Tabs", category: .actions,
              description: "Underlined tab bar with an animated indicator."),
        .init(id: "copy-button", name: "Copy Button", category: .actions,
              description: "Copies a value to the pasteboard with confirmation."),
        // Forms
        .init(id: "input", name: "Input", category: .forms,
              description: "Text input with sizes, states, icon slots, and clearable support."),
        .init(id: "textarea", name: "Textarea", category: .forms,
              description: "Multi-line text input."),
        .init(id: "select", name: "Select", category: .forms,
              description: "A styled dropdown of options."),
        .init(id: "checkbox", name: "Checkbox", category: .forms,
              description: "Boolean toggle with an optional label."),
        .init(id: "radio", name: "Radio", category: .forms,
              description: "Single choice among a set of options."),
        .init(id: "slider", name: "Slider", category: .forms,
              description: "Drag to pick a value in a range."),
        .init(id: "number-input", name: "Number Input", category: .forms,
              description: "Numeric value with increment / decrement steppers."),
        .init(id: "pin-input", name: "Pin Input", category: .forms,
              description: "Fixed-length code entry."),
        // Typography
        .init(id: "text", name: "Text", category: .typography,
              description: "Polymorphic text with the full type scale, weights, and tones."),
        .init(id: "kbd", name: "Kbd", category: .typography,
              description: "Keyboard key cap for shortcuts."),
        .init(id: "code-block", name: "Code Block", category: .typography,
              description: "Monospaced code surface."),
        // Data Display
        .init(id: "badge", name: "Badge", category: .dataDisplay,
              description: "Small status descriptor for counts, states, and labels."),
        .init(id: "chip", name: "Chip", category: .dataDisplay,
              description: "Compact label, selectable or removable."),
        .init(id: "tag", name: "Tag", category: .dataDisplay,
              description: "Minimal inline label."),
        .init(id: "avatar", name: "Avatar", category: .dataDisplay,
              description: "Circular identity token with image, initials, or fallback."),
        .init(id: "avatar-group", name: "Avatar Group", category: .dataDisplay,
              description: "Overlapping stack of avatars."),
        .init(id: "table", name: "Table", category: .dataDisplay,
              description: "Columnar data table."),
        .init(id: "list-item", name: "List Item", category: .dataDisplay,
              description: "A row with icon, title, subtitle, and trailing slot."),
        .init(id: "timeline", name: "Timeline", category: .dataDisplay,
              description: "Vertical sequence of events."),
        .init(id: "breadcrumb", name: "Breadcrumb", category: .dataDisplay,
              description: "Hierarchical navigation trail."),
        .init(id: "pagination", name: "Pagination", category: .dataDisplay,
              description: "Page navigation control."),
        .init(id: "sparkline", name: "Sparkline", category: .dataDisplay,
              description: "Tiny inline trend chart."),
        .init(id: "color-swatch", name: "Color Swatch", category: .dataDisplay,
              description: "A single token color with its label."),
        // Feedback
        .init(id: "alert", name: "Alert", category: .feedback,
              description: "Inline contextual message with an intent."),
        .init(id: "toast", name: "Toast", category: .feedback,
              description: "Transient elevated notification."),
        .init(id: "spinner", name: "Spinner", category: .feedback,
              description: "Indeterminate loading indicator."),
        .init(id: "progress", name: "Progress", category: .feedback,
              description: "Determinate linear and circular progress."),
        .init(id: "meter", name: "Meter", category: .feedback,
              description: "Bounded gauge that shifts color by level."),
        .init(id: "rating", name: "Rating", category: .feedback,
              description: "Star rating input."),
        .init(id: "indicator", name: "Indicator", category: .feedback,
              description: "Status dot, optionally pulsing."),
        .init(id: "skeleton", name: "Skeleton", category: .feedback,
              description: "Shimmering placeholder for loading content."),
        // Overlay
        .init(id: "dialog", name: "Dialog", category: .overlay,
              description: "Modal dialog with scrim, title, and content."),
        .init(id: "popover", name: "Popover", category: .overlay,
              description: "Anchored floating panel."),
        .init(id: "tooltip", name: "Tooltip", category: .overlay,
              description: "Hover hint."),
        .init(id: "collapsible", name: "Collapsible", category: .overlay,
              description: "Expand/collapse disclosure section."),
        // Layout
        .init(id: "card", name: "Card", category: .layout,
              description: "A surface container with elevated, outlined, filled, and glass variants."),
        .init(id: "stack", name: "Stack", category: .layout,
              description: "Token-spaced vertical or horizontal stack."),
        .init(id: "grid", name: "Grid", category: .layout,
              description: "Adaptive token-gapped grid."),
        .init(id: "box", name: "Box", category: .layout,
              description: "A padded surface with optional fill + radius."),
        .init(id: "separator", name: "Separator", category: .layout,
              description: "A thin dividing line."),
    ]

    public static func byCategory() -> [(category: ComponentCategory, items: [ComponentMeta])] {
        ComponentCategory.allCases.compactMap { cat in
            let items = all.filter { $0.category == cat }
            return items.isEmpty ? nil : (cat, items)
        }
    }

    public static func find(_ id: String) -> ComponentMeta? {
        all.first { $0.id == id }
    }
}
