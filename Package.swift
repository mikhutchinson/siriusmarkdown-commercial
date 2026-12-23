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
        .binaryTarget(name: "SiriusMarkdown", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.32/SiriusMarkdown.xcframework.zip", checksum: "8efdeef4018970adf9a1ede41604e1b8773170dbb4f731225f52830f492f7106"),
        .binaryTarget(name: "SiriusMarkdownCore", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.32/SiriusMarkdownCore.xcframework.zip", checksum: "988ba6faf36ca0d70312ee66699af6d0f3265e3d057ab27e94b39173527eb531"),
        .binaryTarget(name: "SiriusMarkdownSwiftUI", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.32/SiriusMarkdownSwiftUI.xcframework.zip", checksum: "6174cb51690ed7b42e9588cb52ea257bdc01cb08e16d61db3b1fa66e5769525e"),
        .binaryTarget(name: "SiriusMarkdownMathEngine", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.32/SiriusMarkdownMathEngine.xcframework.zip", checksum: "1e06a67a98dcbdcfa7f93d22eae2c80e3ab9490183f5fe4d2af3d3a9042946ee"),
        .binaryTarget(name: "SiriusMarkdownMath", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.32/SiriusMarkdownMath.xcframework.zip", checksum: "5752941e0aa589e9ea7035d6dbc31a9afae03157c0ff3bdb0ba4dd323cab0b8f"),
        .binaryTarget(name: "SiriusMarkdownPretextSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.32/SiriusMarkdownPretextSupport.xcframework.zip", checksum: "2db443bec5257b9ce1645c404423a984af86bb4beb9128098917c7b5e1c4ca2f"),
        .binaryTarget(name: "SiriusMarkdownQuickLook", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.32/SiriusMarkdownQuickLook.xcframework.zip", checksum: "f02bba94f6e49af92317021868b13cc5a0932d0ba3a5edd304e1cd9622868666"),
        .binaryTarget(name: "SiriusMarkdownSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.32/SiriusMarkdownSupport.xcframework.zip", checksum: "dc99dce0eb0b7a87c14228626aede77fbf5544c66bd8a4f774a2c95a6c91573a")
    ]
)
