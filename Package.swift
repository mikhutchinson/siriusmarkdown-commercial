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
        .binaryTarget(name: "SiriusMarkdown", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.30/SiriusMarkdown.xcframework.zip", checksum: "8afc4a42c61477d240873c3a29277f298fd31c7e80b545368f56f6c1bb77e590"),
        .binaryTarget(name: "SiriusMarkdownCore", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.30/SiriusMarkdownCore.xcframework.zip", checksum: "39d76f16feb596dc1a7efd2121ff720ffc07b1014ef034109f125b4a586e7d5d"),
        .binaryTarget(name: "SiriusMarkdownSwiftUI", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.30/SiriusMarkdownSwiftUI.xcframework.zip", checksum: "1138e064b8d9c72a66cf3229e9d18a87e747faadc3f1a686e0e599307899c66c"),
        .binaryTarget(name: "SiriusMarkdownMathEngine", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.30/SiriusMarkdownMathEngine.xcframework.zip", checksum: "ffc54f3c20c58a1e9dbc57162b1a41f4a81b6e97f36af4dfb42ffc0e10612eee"),
        .binaryTarget(name: "SiriusMarkdownMath", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.30/SiriusMarkdownMath.xcframework.zip", checksum: "a3bd6713cb13262298b636220da7114132de31eb43d58139c5d3a644b0369279"),
        .binaryTarget(name: "SiriusMarkdownPretextSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.30/SiriusMarkdownPretextSupport.xcframework.zip", checksum: "7cb78d55ca91977820cee78e9b00eb99eccbd1e2ea449f977382371c5a737cf5"),
        .binaryTarget(name: "SiriusMarkdownQuickLook", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.30/SiriusMarkdownQuickLook.xcframework.zip", checksum: "6900abcabeb22d73a64474a0c01b0779bea33400767276056e4522cdc38e06d5"),
        .binaryTarget(name: "SiriusMarkdownSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.30/SiriusMarkdownSupport.xcframework.zip", checksum: "2bb2ec34f75d630f12ec7dac5730352fe6f85573f466ffb02ecc863d011cf4cb")
    ]
)
