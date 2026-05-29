import SwiftUI
import BaseKit

/// Sidebar selection — either a component slug or a token page.
enum GallerySelection: Hashable {
    case component(String)
    case tokens(TokenPage)
}

enum TokenPage: String, CaseIterable, Hashable {
    case colors = "Colors"
    case typography = "Typography"
    case spacing = "Spacing & Radius"
    case animations = "Animations"
}

struct GalleryRootView: View {
    @Environment(BaseTheme.self) private var theme
    @Environment(\.baseColors) private var colors
    @State private var selection: GallerySelection = .component("button")
    @State private var showInspector = true

    var body: some View {
        NavigationSplitView {
            GallerySidebar(selection: $selection)
                .navigationSplitViewColumnWidth(min: 220, ideal: 240, max: 300)
        } detail: {
            HStack(spacing: 0) {
                detail
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(colors.bgPrimary)
                if showInspector {
                    BaseSeparator(axis: .vertical)
                    ThemeInspector()
                        .frame(width: 280)
                        .background(colors.bgSecondary)
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    withAnimation(Transition.normal) { showInspector.toggle() }
                } label: {
                    Image(systemName: "slider.horizontal.3")
                }
                .help("Toggle theme inspector")
            }
        }
    }

    @ViewBuilder private var detail: some View {
        switch selection {
        case .component(let id):
            if let meta = ComponentRegistry.find(id) {
                ComponentDetail(meta: meta)
            } else {
                placeholder
            }
        case .tokens(let page):
            TokenBrowser(page: page)
        }
    }

    private var placeholder: some View {
        BaseText("Select a component").tone(.secondary)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Sidebar

struct GallerySidebar: View {
    @Environment(\.baseColors) private var colors
    @Binding var selection: GallerySelection

    var body: some View {
        List(selection: Binding(
            get: { selection },
            set: { if let v = $0 { selection = v } }
        )) {
            Section("Foundations") {
                ForEach(TokenPage.allCases, id: \.self) { page in
                    Label(page.rawValue, systemImage: icon(page))
                        .tag(GallerySelection.tokens(page))
                }
            }
            ForEach(ComponentRegistry.byCategory(), id: \.category) { group in
                Section(group.category.rawValue) {
                    ForEach(group.items) { meta in
                        Text(meta.name)
                            .tag(GallerySelection.component(meta.id))
                    }
                }
            }
        }
        .listStyle(.sidebar)
        .safeAreaInset(edge: .top) {
            HStack(spacing: 8) {
                BaseBadge("BaseKit").variant(.accent)
                BaseText("Design System").scale(TypeScale.sm).tone(.tertiary)
                Spacer()
            }
            .padding(.horizontal, Spacing.sp3)
            .padding(.vertical, Spacing.sp2)
        }
    }

    private func icon(_ p: TokenPage) -> String {
        switch p {
        case .colors: return "paintpalette"
        case .typography: return "textformat"
        case .spacing: return "ruler"
        case .animations: return "wand.and.rays"
        }
    }
}
