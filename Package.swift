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
        .binaryTarget(name: "SiriusMarkdown", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.29/SiriusMarkdown.xcframework.zip", checksum: "cec16cb1393a35fe06af73d2fc11a369961ba59acd43a651e6043c4021f5edf2"),
        .binaryTarget(name: "SiriusMarkdownCore", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.29/SiriusMarkdownCore.xcframework.zip", checksum: "607b3ceb8dafa7d5eee1a782452d3b52ad63f20c2f467d3921fcfd56150f169b"),
        .binaryTarget(name: "SiriusMarkdownSwiftUI", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.29/SiriusMarkdownSwiftUI.xcframework.zip", checksum: "d17ed27401656a0b105b92797759fe50a75f038a9b65e1cb6227751d529d5b95"),
        .binaryTarget(name: "SiriusMarkdownMathEngine", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.29/SiriusMarkdownMathEngine.xcframework.zip", checksum: "3e4dabcb47de010a736648e3aca3e41d9fc5fef83cbf4393a1adc7d87e2e8e14"),
        .binaryTarget(name: "SiriusMarkdownMath", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.29/SiriusMarkdownMath.xcframework.zip", checksum: "99a7aa6672f1fef34b410f4622abb4d917037f269969827c878de0ad37f1b262"),
        .binaryTarget(name: "SiriusMarkdownPretextSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.29/SiriusMarkdownPretextSupport.xcframework.zip", checksum: "c7bb92febca89fe8cd5854c0d4166550801d0a3a838b0d8c8003412a700cfab5"),
        .binaryTarget(name: "SiriusMarkdownQuickLook", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.29/SiriusMarkdownQuickLook.xcframework.zip", checksum: "9e11e3afd95bb7a52c843b130b614e78ae4366ba4c11e7767cf90f2d992f4902"),
        .binaryTarget(name: "SiriusMarkdownSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.29/SiriusMarkdownSupport.xcframework.zip", checksum: "75bcbcfe93e660e6594ca707d7a0e253bf39140f161fb15c2755b656124c25d0")
    ]
)
