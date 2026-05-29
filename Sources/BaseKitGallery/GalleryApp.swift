import SwiftUI
import BaseKit

// BaseKit Gallery — a macOS app to browse the kit and live-modify its
// theme tokens (appearance, accent, radius scale, density). The Swift
// analogue of the React docs site (Sidebar + PlaygroundCanvas + ThemeToggle).
@main
struct GalleryApp: App {
    @State private var theme = BaseTheme()

    var body: some Scene {
        WindowGroup("BaseKit") {
            GalleryRootView()
                .environment(theme)
                .baseTheme(theme)
                .frame(minWidth: 900, minHeight: 600)
                .preferredColorScheme(theme.preferredColorScheme)
        }
        .windowStyle(.titleBar)
    }
}
