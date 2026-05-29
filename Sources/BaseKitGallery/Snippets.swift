import Foundation
import BaseKit

/// Swift usage snippets per component (the CodeTabs analogue). Button
/// reflects the live prop selections; the rest are canonical examples.
enum GallerySnippets {
    static func code(for id: String,
                     variantIdx: Int, sizeIdx: Int, shapeIdx: Int,
                     loading: Bool, fullWidth: Bool, disabled: Bool) -> String {
        switch id {
        case "button":
            var s = "BaseButton(\"Button\") { save() }"
            s += "\n  .variant(.\(ButtonVariant.allCases[variantIdx].rawValue))"
            s += "\n  .size(.\(ControlSize.allCases[sizeIdx].rawValue))"
            if shapeIdx != 1 { s += "\n  .shape(.\(Shape.allCases[shapeIdx].rawValue))" }
            if loading { s += "\n  .loading(true)" }
            if fullWidth { s += "\n  .fullWidth()" }
            if disabled { s += "\n  .disabled(true)" }
            return s
        case "button-group":
            return "BaseButtonGroup(selection: $tab, items: [\n  (\"a\", \"Day\"), (\"b\", \"Week\"), (\"c\", \"Month\")\n])"
        case "toggle": return "BaseToggle(\"Enabled\", isOn: $on)"
        case "segmented-control":
            return "BaseSegmentedControl(selection: $value, options: [\n  (\"a\", \"Day\"), (\"b\", \"Week\")\n])"
        case "tabs":
            return "BaseTabs(selection: $tab, tabs: [\n  (\"a\", \"Overview\"), (\"b\", \"Activity\")\n])"
        case "copy-button": return "BaseCopyButton(\"value to copy\")"
        case "input": return "BaseInput(\"Placeholder\", text: $text)\n  .size(.md)\n  .clearable()"
        case "textarea": return "BaseTextarea(\"Write a note…\", text: $text)"
        case "select":
            return "BaseSelect(selection: $fruit, options: [\n  (\"a\", \"Apple\"), (\"b\", \"Banana\")\n])"
        case "checkbox": return "BaseCheckbox(\"Accept terms\", isOn: $on)"
        case "radio":
            return "BaseRadioGroup(selection: $choice, options: [\n  (\"a\", \"Option A\"), (\"b\", \"Option B\")\n])"
        case "slider": return "BaseSlider(value: $value, in: 0...1)"
        case "number-input": return "BaseNumberInput(value: $count).range(0...10)"
        case "pin-input": return "BasePinInput(code: $code, length: 4)"
        case "text": return "BaseText(\"The quick brown fox\")\n  .scale(TypeScale.lg)\n  .tone(.secondary)"
        case "kbd": return "BaseKbd(\"⌘\"); BaseKbd(\"K\")"
        case "code-block": return "BaseCodeBlock(\"let x = 1\")"
        case "badge": return "BaseBadge(\"New\").variant(.accent).pill()"
        case "chip": return "BaseChip(\"Designers\").selected(true).icon(\"tag\")"
        case "tag": return "BaseTag(\"success\").intent(.success)"
        case "avatar": return "BaseAvatar(initials: \"MW\").size(56).status(.success)"
        case "avatar-group": return "BaseAvatarGroup([\"MW\", \"AB\", \"CD\", \"EF\"])"
        case "table":
            return "BaseTable(\n  columns: [BaseTableColumn(\"Name\"), BaseTableColumn(\"Role\")],\n  rows: [[\"Matt\", \"Owner\"], [\"Ada\", \"Admin\"]]\n)"
        case "list-item": return "BaseListItem(\"Wi-Fi\").subtitle(\"Connected\").icon(\"wifi\").trailing(\"On\")"
        case "timeline":
            return "BaseTimeline([\n  (\"Created\", \"Project initialized\"),\n  (\"Shipped\", \"Released v1.0\")\n])"
        case "breadcrumb": return "BaseBreadcrumb([\"Home\", \"Library\", \"BaseKit\"])"
        case "pagination": return "BasePagination(page: $page, total: 5)"
        case "sparkline": return "BaseSparkline([3, 7, 4, 9, 6, 11, 8]).size(width: 200, height: 56)"
        case "color-swatch": return "BaseColorSwatch(BaseColors.accent[6], label: \"accent 6\")"
        case "alert": return "BaseAlert(\"Heads up\")\n  .message(\"Inline message.\")\n  .intent(.info)"
        case "toast": return "BaseToast(\"Saved your changes\").intent(.success)"
        case "spinner": return "BaseSpinner(size: 24)"
        case "progress": return "BaseProgress(value: 0.6)\nBaseCircularProgress(value: 0.6)"
        case "meter": return "BaseMeter(value: 0.6, label: \"Disk usage\")"
        case "rating": return "BaseRating(value: $stars, max: 5)"
        case "indicator": return "BaseIndicator(.success).pulsing()"
        case "skeleton": return "BaseSkeleton(width: 240, height: 16)"
        case "dialog":
            return "BaseDialog(\"Confirm\", isPresented: $open) {\n  BaseText(\"Are you sure?\")\n}"
        case "popover":
            return "BasePopover {\n  BaseButton(\"Open\")\n} content: {\n  BaseText(\"Panel\")\n}"
        case "tooltip": return "BaseButton(\"Hover me\").baseTooltip(\"Helpful hint\")"
        case "collapsible":
            return "BaseCollapsible(\"Advanced options\") {\n  BaseText(\"Hidden content\")\n}"
        case "card":
            return "BaseCard(variant: .glass) {\n  BaseText(\"Card title\")\n}"
        case "stack":
            return "BaseStack(.horizontal, spacing: Spacing.sp3) {\n  BaseChip(\"One\"); BaseChip(\"Two\")\n}"
        case "grid":
            return "BaseGrid(minItemWidth: 80) {\n  ForEach(items) { … }\n}"
        case "box": return "BaseBox(filled: true) {\n  BaseText(\"Boxed\")\n}"
        case "separator": return "BaseSeparator()\nBaseSeparator(axis: .vertical)"
        default: return "// \(id)"
        }
    }
}
