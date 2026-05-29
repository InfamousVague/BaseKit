import SwiftUI
import BaseKit

/// Per-component playground: a live preview canvas, interactive prop
/// controls, and a Swift usage snippet. The Swift analogue of
/// PlaygroundCanvas.tsx + CodeTabs.tsx.
struct ComponentDetail: View {
    @Environment(\.baseColors) private var colors
    let meta: ComponentMeta

    // Shared playground state (each component reads what it needs).
    @State private var variantIdx = 0
    @State private var sizeIdx = 1            // md
    @State private var shapeIdx = 1           // default
    @State private var loading = false
    @State private var fullWidth = false
    @State private var disabled = false
    @State private var boolValue = true
    @State private var sliderValue = 0.6
    @State private var text = "Hello"
    @State private var selStr = "a"
    @State private var page = 2
    @State private var num = 3
    @State private var rating = 4
    @State private var dialogOpen = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.sp6) {
                head
                canvas
                if !controls.isEmpty { controlsSection }
                snippetSection
            }
            .padding(Spacing.sp8)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var head: some View {
        VStack(alignment: .leading, spacing: Spacing.sp2) {
            HStack(spacing: Spacing.sp3) {
                BaseText(meta.name).scale(TypeScale.xxl).weight(.bold)
                BaseBadge(meta.status.rawValue).variant(meta.status == .stable ? .success : .warning).pill()
                BaseBadge(meta.category.rawValue).variant(.neutral).pill()
            }
            BaseText(meta.description).scale(TypeScale.base).tone(.secondary)
        }
    }

    private var canvas: some View {
        ZStack {
            preview
                .padding(Spacing.sp12)
                .frame(maxWidth: .infinity, minHeight: 200)
        }
        .background(
            RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                .fill(colors.bgSecondary)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Radius.lg, style: .continuous)
                .strokeBorder(colors.borderDefault, lineWidth: 1)
        )
    }

    private var controlsSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sp3) {
            BaseText("Props").scale(TypeScale.xs).tone(.tertiary).weight(.semibold)
            BaseCard(variant: .outlined) {
                VStack(alignment: .leading, spacing: Spacing.sp4) {
                    ForEach(Array(controls.enumerated()), id: \.offset) { _, ctrl in ctrl }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    // MARK: - Code snippet (item 3)

    private var snippetSection: some View {
        VStack(alignment: .leading, spacing: Spacing.sp3) {
            HStack {
                BaseText("Usage").scale(TypeScale.xs).tone(.tertiary).weight(.semibold)
                Spacer()
                BaseCopyButton(snippet)
            }
            BaseCodeBlock(snippet)
        }
    }

    // MARK: - Preview per component

    @ViewBuilder private var preview: some View {
        switch meta.id {
        case "button":
            BaseButton(loading ? "Loading" : "Button")
                .variant(ButtonVariant.allCases[variantIdx])
                .size(ControlSize.allCases[sizeIdx])
                .shape(Shape.allCases[shapeIdx])
                .loading(loading).fullWidth(fullWidth).disabled(disabled)
        case "button-group":
            BaseButtonGroup(selection: $selStr, items: [("a","Day"),("b","Week"),("c","Month")])
        case "toggle":
            BaseToggle("Enabled", isOn: $boolValue).size(ControlSize.allCases[sizeIdx])
        case "segmented-control":
            BaseSegmentedControl(selection: $selStr, options: [("a","Day"),("b","Week"),("c","Month")]).frame(width: 280)
        case "tabs":
            BaseTabs(selection: $selStr, tabs: [("a","Overview"),("b","Activity"),("c","Settings")]).frame(width: 320)
        case "copy-button":
            BaseCopyButton("npm install @mattmattmattmatt/base")
        case "input":
            BaseInput("Type here…", text: $text).size(ControlSize.allCases[sizeIdx]).clearable().invalid(disabled).frame(width: 280)
        case "textarea":
            BaseTextarea("Write a note…", text: $text).frame(width: 300)
        case "select":
            BaseSelect(selection: $selStr, options: [("a","Apple"),("b","Banana"),("c","Cherry")]).frame(width: 220)
        case "checkbox":
            BaseCheckbox("Accept terms", isOn: $boolValue)
        case "radio":
            BaseRadioGroup(selection: $selStr, options: [("a","Option A"),("b","Option B"),("c","Option C")])
        case "slider":
            BaseSlider(value: $sliderValue).frame(width: 280)
        case "number-input":
            BaseNumberInput(value: $num).range(0...10)
        case "pin-input":
            BasePinInput(code: .constant("12"), length: 4)
        case "text":
            BaseText("The quick brown fox").scale(TypeScale.all[min(sizeIdx + 2, TypeScale.all.count - 1)])
        case "kbd":
            HStack { BaseKbd("⌘"); BaseKbd("K") }
        case "code-block":
            BaseCodeBlock("let theme = BaseTheme()\ntheme.accent = .mono").frame(width: 320)
        case "badge":
            BaseBadge("Badge").variant(BadgeVariant.allCases[min(variantIdx, BadgeVariant.allCases.count - 1)]).size(ControlSize.allCases[sizeIdx])
        case "chip":
            BaseChip("Designers").selected(boolValue).icon("tag")
        case "tag":
            HStack { BaseTag("default"); BaseTag("success").intent(.success); BaseTag("error").intent(.error) }
        case "avatar":
            BaseAvatar(initials: "MW").size(CGFloat(40 + sizeIdx * 16)).status(.success)
        case "avatar-group":
            BaseAvatarGroup(["MW","AB","CD","EF","GH"])
        case "table":
            BaseTable(columns: [BaseTableColumn("Name"), BaseTableColumn("Role"), BaseTableColumn("Status")],
                      rows: [["Matt","Owner","Active"],["Ada","Admin","Active"],["Linus","Member","Away"]]).frame(width: 420)
        case "list-item":
            BaseListItem("Wi-Fi").subtitle("Connected").icon("wifi").trailing("On").frame(width: 300)
        case "timeline":
            BaseTimeline([("Created","Project initialized"),("Built","CI passed"),("Shipped","Released v1.0")])
        case "breadcrumb":
            BaseBreadcrumb(["Home","Library","BaseKit"])
        case "pagination":
            BasePagination(page: $page, total: 5)
        case "sparkline":
            BaseSparkline([3,7,4,9,6,11,8,13,10,15]).size(width: 200, height: 56)
        case "color-swatch":
            HStack(spacing: Spacing.sp3) {
                ForEach([6,8,10], id: \.self) { step in BaseColorSwatch(BaseColors.accent[step], label: "accent \(step)") }
            }
        case "alert":
            BaseAlert("Heads up").message("This is an inline alert message.")
                .intent(StatusIntent.allCases[min(variantIdx, StatusIntent.allCases.count - 1)]).frame(width: 360)
        case "toast":
            BaseToast("Saved your changes").intent(.success)
        case "spinner":
            BaseSpinner(size: CGFloat(24 + sizeIdx * 12))
        case "progress":
            VStack(spacing: Spacing.sp6) { BaseProgress(value: sliderValue).frame(width: 280); BaseCircularProgress(value: sliderValue) }
        case "meter":
            BaseMeter(value: sliderValue, label: "Disk usage").frame(width: 280)
        case "rating":
            BaseRating(value: $rating)
        case "indicator":
            HStack(spacing: Spacing.sp6) {
                BaseIndicator(.success).pulsing()
                BaseIndicator(.warning)
                BaseIndicator(.error)
            }
        case "skeleton":
            VStack(alignment: .leading, spacing: Spacing.sp2) {
                BaseSkeleton(width: 240, height: 16); BaseSkeleton(width: 180, height: 16); BaseSkeleton(width: 120, height: 16)
            }
        case "dialog":
            VStack {
                BaseButton("Open dialog") { dialogOpen = true }.variant(.primary)
            }
            .overlay {
                BaseDialog("Confirm", isPresented: $dialogOpen) {
                    VStack(alignment: .leading, spacing: Spacing.sp4) {
                        BaseText("Are you sure you want to continue?").tone(.secondary).scale(TypeScale.sm)
                        HStack { Spacer(); BaseButton("Cancel") { dialogOpen = false }.variant(.ghost); BaseButton("Confirm") { dialogOpen = false }.variant(.primary) }
                    }
                }
            }
        case "popover":
            BasePopover {
                BaseButton("Open popover").variant(.secondary)
            } content: {
                VStack(alignment: .leading, spacing: Spacing.sp2) {
                    BaseText("Popover").weight(.semibold)
                    BaseText("Anchored floating panel.").tone(.secondary).scale(TypeScale.sm)
                }
            }
        case "tooltip":
            BaseButton("Hover me").variant(.secondary).baseTooltip("Helpful hint")
        case "collapsible":
            BaseCollapsible("Advanced options", expanded: true) {
                BaseText("Hidden content revealed on expand.").tone(.secondary).scale(TypeScale.sm)
            }.frame(width: 320)
        case "card":
            BaseCard(variant: CardVariant.allCases[min(variantIdx, CardVariant.allCases.count - 1)]) {
                VStack(alignment: .leading, spacing: Spacing.sp2) {
                    BaseText("Card title").scale(TypeScale.lg).weight(.semibold)
                    BaseText("A surface container.").tone(.secondary).scale(TypeScale.sm)
                }
            }.frame(width: 280)
        case "stack":
            BaseStack(.horizontal, spacing: Spacing.sp3) { BaseChip("One"); BaseChip("Two"); BaseChip("Three") }
        case "grid":
            BaseGrid(minItemWidth: 80, spacing: Spacing.sp3) {
                ForEach(0..<6, id: \.self) { i in BaseBox(filled: true) { BaseText("\(i+1)") } }
            }.frame(width: 320)
        case "box":
            BaseBox(filled: true) { BaseText("Boxed content") }
        case "separator":
            VStack(spacing: Spacing.sp3) { BaseText("Above"); BaseSeparator().frame(width: 240); BaseText("Below") }
        default:
            BaseText("Preview coming soon").tone(.tertiary)
        }
    }

    // MARK: - Controls per component

    private var controls: [AnyView] {
        switch meta.id {
        case "button":
            return [
                pickerControl("Variant", ButtonVariant.allCases.map(\.rawValue), $variantIdx),
                pickerControl("Size", ControlSize.allCases.map(\.rawValue), $sizeIdx),
                pickerControl("Shape", Shape.allCases.map(\.rawValue), $shapeIdx),
                toggleControl("Loading", $loading), toggleControl("Full width", $fullWidth), toggleControl("Disabled", $disabled),
            ]
        case "badge": return [pickerControl("Variant", BadgeVariant.allCases.map(\.rawValue), $variantIdx), pickerControl("Size", ControlSize.allCases.map(\.rawValue), $sizeIdx)]
        case "alert": return [pickerControl("Intent", StatusIntent.allCases.map(\.rawValue), $variantIdx)]
        case "card": return [pickerControl("Variant", CardVariant.allCases.map(\.rawValue), $variantIdx)]
        case "input", "toggle": return [pickerControl("Size", ControlSize.allCases.map(\.rawValue), $sizeIdx)]
        case "chip", "checkbox": return [toggleControl(meta.id == "chip" ? "Selected" : "Checked", $boolValue)]
        case "avatar", "spinner", "text": return [pickerControl("Size", ["sm","md","lg"], $sizeIdx)]
        case "progress", "slider", "meter": return [sliderControl("Value", $sliderValue)]
        default: return []
        }
    }

    // MARK: - Control builders

    private func pickerControl(_ label: String, _ options: [String], _ idx: Binding<Int>) -> AnyView {
        AnyView(HStack {
            BaseText(label).scale(TypeScale.sm).tone(.secondary).frame(width: 90, alignment: .leading)
            Picker("", selection: idx) { ForEach(Array(options.enumerated()), id: \.offset) { i, opt in Text(opt.capitalized).tag(i) } }
                .pickerStyle(.segmented).labelsHidden()
        })
    }
    private func toggleControl(_ label: String, _ value: Binding<Bool>) -> AnyView {
        AnyView(HStack {
            BaseText(label).scale(TypeScale.sm).tone(.secondary).frame(width: 90, alignment: .leading)
            BaseToggle(isOn: value).size(.sm); Spacer()
        })
    }
    private func sliderControl(_ label: String, _ value: Binding<Double>) -> AnyView {
        AnyView(HStack {
            BaseText(label).scale(TypeScale.sm).tone(.secondary).frame(width: 90, alignment: .leading)
            BaseSlider(value: value).frame(width: 200); Spacer()
        })
    }

    // MARK: - Snippets

    private var snippet: String { GallerySnippets.code(for: meta.id,
                                                       variantIdx: variantIdx, sizeIdx: sizeIdx, shapeIdx: shapeIdx,
                                                       loading: loading, fullWidth: fullWidth, disabled: disabled) }
}
