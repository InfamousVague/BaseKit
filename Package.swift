// swift-tools-version: 5.9
import PackageDescription

// BaseKit — a Swift/SwiftUI port of the @mattmattmattmatt/base design
// system (Libs/base). Mirrors its token architecture (color ramps +
// semantic light/dark tokens, spacing, radius/shape, typography,
// elevation, animation, glass) and its primitive component vocabulary.
//
//   BaseKit         — the library you import into Swift projects.
//   BaseKitGallery  — a macOS app to browse + live-modify the kit.
let package = Package(
    name: "BaseKit",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "BaseKit", targets: ["BaseKit"]),
        .executable(name: "BaseKitGallery", targets: ["BaseKitGallery"]),
    ],
    targets: [
        .target(
            name: "BaseKit",
            path: "Sources/BaseKit"
        ),
        .executableTarget(
            name: "BaseKitGallery",
            dependencies: ["BaseKit"],
            path: "Sources/BaseKitGallery"
        ),
    ]
)
