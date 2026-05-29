import SwiftUI

// Table — a simple columnar data table. (port of primitives/table)
public struct BaseTableColumn: Identifiable {
    public let id = UUID()
    public let title: String
    public let width: CGFloat?
    public init(_ title: String, width: CGFloat? = nil) { self.title = title; self.width = width }
}

public struct BaseTable: View {
    @Environment(\.baseColors) private var colors
    private let columns: [BaseTableColumn]
    private let rows: [[String]]
    public init(columns: [BaseTableColumn], rows: [[String]]) {
        self.columns = columns; self.rows = rows
    }
    public var body: some View {
        VStack(spacing: 0) {
            // Header
            row(cells: columns.map { $0.title }, header: true)
            Rectangle().fill(colors.borderDefault).frame(height: 1)
            // Body
            ForEach(Array(rows.enumerated()), id: \.offset) { i, r in
                row(cells: r, header: false)
                if i < rows.count - 1 {
                    Rectangle().fill(colors.borderSubtle).frame(height: 1)
                }
            }
        }
        .background(colors.bgSecondary)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Radius.md, style: .continuous).strokeBorder(colors.borderDefault, lineWidth: 1))
    }
    private func row(cells: [String], header: Bool) -> some View {
        HStack(spacing: 0) {
            ForEach(Array(cells.enumerated()), id: \.offset) { i, cell in
                Text(cell)
                    .font(BaseFont.sans(size: TypeScale.sm.size, weight: header ? .semibold : .regular))
                    .foregroundStyle(header ? colors.textSecondary : colors.textPrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .frame(width: i < columns.count ? columns[i].width : nil, alignment: .leading)
                    .padding(.horizontal, Spacing.sp3)
                    .padding(.vertical, Spacing.sp2 + 2)
            }
        }
    }
}

// PinInput — fixed-length code entry. (port of primitives/pin-input)
public struct BasePinInput: View {
    @Environment(\.baseColors) private var colors
    @Binding private var code: String
    private let length: Int
    public init(code: Binding<String>, length: Int = 4) { self._code = code; self.length = length }
    public var body: some View {
        HStack(spacing: Spacing.sp2) {
            ForEach(0..<length, id: \.self) { i in
                Text(char(at: i))
                    .font(BaseFont.mono(size: TypeScale.lg.size, weight: .semibold))
                    .foregroundStyle(colors.textPrimary)
                    .frame(width: 44, height: 52)
                    .background(colors.bgSecondary)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: Radius.md, style: .continuous)
                            .strokeBorder(i == code.count ? colors.accent : colors.borderDefault,
                                          lineWidth: i == code.count ? 2 : 1)
                    )
            }
        }
    }
    private func char(at i: Int) -> String {
        i < code.count ? String(Array(code)[i]) : ""
    }
}

// ButtonGroup — segmented set of buttons. (port of primitives/button-group)
public struct BaseButtonGroup<T: Hashable>: View {
    @Environment(\.baseColors) private var colors
    @Environment(\.baseRadiusScale) private var radiusScale
    @Binding private var selection: T
    private let items: [(value: T, label: String)]
    public init(selection: Binding<T>, items: [(value: T, label: String)]) {
        self._selection = selection; self.items = items
    }
    public var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.offset) { i, item in
                Button { selection = item.value } label: {
                    Text(item.label)
                        .font(BaseFont.sans(size: TypeScale.sm.size, weight: .medium))
                        .foregroundStyle(selection == item.value ? colors.accentForeground : colors.textPrimary)
                        .padding(.horizontal, Spacing.sp3)
                        .frame(height: 34)
                        .background(selection == item.value ? colors.accent : colors.bgElevated)
                }
                .buttonStyle(.plain)
                if i < items.count - 1 {
                    Rectangle().fill(colors.borderDefault).frame(width: 1, height: 34)
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: Radius.md * radiusScale, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Radius.md * radiusScale, style: .continuous).strokeBorder(colors.borderDefault, lineWidth: 1))
        .animation(Transition.fast, value: selection)
    }
}

// CodeBlock — monospaced code surface. (port of primitives/code-block)
public struct BaseCodeBlock: View {
    @Environment(\.baseColors) private var colors
    private let code: String
    public init(_ code: String) { self.code = code }
    public var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            Text(code)
                .font(BaseFont.mono(size: TypeScale.sm.size, weight: .regular))
                .foregroundStyle(colors.textPrimary)
                .padding(Spacing.sp4)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(colors.bgInset)
        .clipShape(RoundedRectangle(cornerRadius: Radius.md, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Radius.md, style: .continuous).strokeBorder(colors.borderDefault, lineWidth: 1))
    }
}
