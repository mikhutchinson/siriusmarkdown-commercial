// swift-tools-version: 6.3
import PackageDescription

let package = Package(
    name: "SiriusMarkdown",
    platforms: [.macOS(.v13), .iOS(.v16), .visionOS(.v1)],
    products: [
        .library(name: "SiriusMarkdown", targets: ["SiriusMarkdownCore", "SiriusMarkdownSupport", "SiriusMarkdownSwiftUI", "SiriusMarkdownMathEngine", "SiriusMarkdown"]),
        .library(name: "SiriusMarkdownCore", targets: ["SiriusMarkdownCore", "SiriusMarkdownSupport"]),
        .library(name: "SiriusMarkdownSwiftUI", targets: ["SiriusMarkdownCore", "SiriusMarkdownSupport", "SiriusMarkdownSwiftUI", "SiriusMarkdownMathEngine"]),
        .library(name: "SiriusMarkdownMathEngine", targets: ["SiriusMarkdownCore", "SiriusMarkdownSupport", "SiriusMarkdownMathEngine"]),
        .library(name: "SiriusMarkdownMath", targets: ["SiriusMarkdownCore", "SiriusMarkdownSupport", "SiriusMarkdownSwiftUI", "SiriusMarkdownMathEngine", "SiriusMarkdownMath"]),
        .library(name: "SiriusMarkdownPretextSupport", targets: ["SiriusMarkdownCore", "SiriusMarkdownSupport", "SiriusMarkdownPretextSupport"]),
        .library(name: "SiriusMarkdownQuickLook", targets: ["SiriusMarkdownCore", "SiriusMarkdownSupport", "SiriusMarkdownSwiftUI", "SiriusMarkdownMathEngine", "SiriusMarkdownMath", "SiriusMarkdownQuickLook"])
    ],
    targets: [
        .binaryTarget(name: "SiriusMarkdown", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.31/SiriusMarkdown.xcframework.zip", checksum: "d909e386ee5db5310dfebdc4fb803c0e6226f8bf1041e9f69f1e6bfc3020b8d9"),
        .binaryTarget(name: "SiriusMarkdownCore", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.31/SiriusMarkdownCore.xcframework.zip", checksum: "a6c1015111f211790134651738a6bdea0f30f3b716c4505c793308c04ee17b9b"),
        .binaryTarget(name: "SiriusMarkdownSwiftUI", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.31/SiriusMarkdownSwiftUI.xcframework.zip", checksum: "1b404fdf42cb90a9c735f2c2d75d9365c00a623d55c1c540e19d24ca5812c0af"),
        .binaryTarget(name: "SiriusMarkdownMathEngine", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.31/SiriusMarkdownMathEngine.xcframework.zip", checksum: "126db7ff5caea0a6820b613cee402ff35e1f387a4358fd033260aeb52f05a49f"),
        .binaryTarget(name: "SiriusMarkdownMath", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.31/SiriusMarkdownMath.xcframework.zip", checksum: "ea7615b5affe3e28450d44300c097ba3abc709dde390a65960345912a0cb29e1"),
        .binaryTarget(name: "SiriusMarkdownPretextSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.31/SiriusMarkdownPretextSupport.xcframework.zip", checksum: "a77f0d3c8960bf628a73fd2192497ec5a5b6f79c040c69bf9a02568f89882a5a"),
        .binaryTarget(name: "SiriusMarkdownQuickLook", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.31/SiriusMarkdownQuickLook.xcframework.zip", checksum: "c7d57d7f92e393f940d26d03c4bb635fec0e3bef40230bda0fc860964a503d81"),
        .binaryTarget(name: "SiriusMarkdownSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.31/SiriusMarkdownSupport.xcframework.zip", checksum: "80ad0a03eee9710d9bd41e3840f21b2f60d6512cd8c40b54a18e976ea8c014a8")
    ]
)
