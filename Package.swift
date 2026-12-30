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
        .binaryTarget(name: "SiriusMarkdown", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.35/SiriusMarkdown.xcframework.zip", checksum: "012aabcc5f859bf42c611ae21a697be125afead44cf279a763cdda736431454e"),
        .binaryTarget(name: "SiriusMarkdownCore", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.35/SiriusMarkdownCore.xcframework.zip", checksum: "a925054ecca612844e4809c8771f67bbf67e436944ccf4aeb235c7f1ead9548b"),
        .binaryTarget(name: "SiriusMarkdownSwiftUI", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.35/SiriusMarkdownSwiftUI.xcframework.zip", checksum: "302b7ef72e5a0cfae10ea39a8947e8a9407a070ac9e5bc82b0b421c890aa52e7"),
        .binaryTarget(name: "SiriusMarkdownMathEngine", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.35/SiriusMarkdownMathEngine.xcframework.zip", checksum: "55a6c5ed04c4cde28f32a938170d7b09c87d3633462fc4470b21a987e8bc5e87"),
        .binaryTarget(name: "SiriusMarkdownMath", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.35/SiriusMarkdownMath.xcframework.zip", checksum: "5fb5df1d5c58d2fc47634aa9b73806f39bf2677114c72d8dc2bbb01833204ab5"),
        .binaryTarget(name: "SiriusMarkdownPretextSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.35/SiriusMarkdownPretextSupport.xcframework.zip", checksum: "ef2f502140b6be3cadd9a761efff8f4ab817e16d9e41d3ddbd32fd7fc22d58e0"),
        .binaryTarget(name: "SiriusMarkdownQuickLook", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.35/SiriusMarkdownQuickLook.xcframework.zip", checksum: "66090fc28c4060988a97ce5d9dc398e3326e20ad608c28aa0c6a53019a6f6963"),
        .binaryTarget(name: "SiriusMarkdownSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.35/SiriusMarkdownSupport.xcframework.zip", checksum: "cf2e63e2ec8fa45f20e9cf8cd02a9af2f6748863e74b41d10b152de8bb50c78c")
    ]
)
