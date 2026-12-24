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
        .binaryTarget(name: "SiriusMarkdown", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.33/SiriusMarkdown.xcframework.zip", checksum: "8f69d047de3e9cf160f490ec67b53bbb9df1d3d86c7f5da59fde5d60d0bb8c48"),
        .binaryTarget(name: "SiriusMarkdownCore", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.33/SiriusMarkdownCore.xcframework.zip", checksum: "9cafc124056ec10580547b02c41a80051a2023b35416c5c481b0863bdf35f76c"),
        .binaryTarget(name: "SiriusMarkdownSwiftUI", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.33/SiriusMarkdownSwiftUI.xcframework.zip", checksum: "3f991b9fadde3a68948225ed503dd69cb651206c9e671e89dc5626f98ab9635b"),
        .binaryTarget(name: "SiriusMarkdownMathEngine", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.33/SiriusMarkdownMathEngine.xcframework.zip", checksum: "7781bd8d5fe655daf791960dcecbd58f24a24b3ee7a07af1bad750b1ddd4dba3"),
        .binaryTarget(name: "SiriusMarkdownMath", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.33/SiriusMarkdownMath.xcframework.zip", checksum: "e504f5a3babc21866e3241989e1153fc4cf75ca9d25d85b43bba7738a39e9d7c"),
        .binaryTarget(name: "SiriusMarkdownPretextSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.33/SiriusMarkdownPretextSupport.xcframework.zip", checksum: "b191aaf35c1a491bd78e56f67a28ce284c28a61df946c94025d18c3a3cf17d02"),
        .binaryTarget(name: "SiriusMarkdownQuickLook", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.33/SiriusMarkdownQuickLook.xcframework.zip", checksum: "ea397a5a13dfbc5cca855d35c105991436cf0be3a9b23f6441ee88ec40e008b7"),
        .binaryTarget(name: "SiriusMarkdownSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.33/SiriusMarkdownSupport.xcframework.zip", checksum: "ba98f14a8fe49a88b12c4d96a3fc1d5f1c85b5b95d69b5abfdcbafaf5b36264e")
    ]
)
