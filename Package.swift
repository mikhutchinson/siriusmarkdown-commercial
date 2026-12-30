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
        .binaryTarget(name: "SiriusMarkdown", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.36/SiriusMarkdown.xcframework.zip", checksum: "5f0e6b19c4411c438da57586d603660bbc777b08cb6f4720aa6bdbb483dc3421"),
        .binaryTarget(name: "SiriusMarkdownCore", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.36/SiriusMarkdownCore.xcframework.zip", checksum: "71bdef339b94eff9af899941449ab971848de2381dab36a1ec95ddee58fbbc2f"),
        .binaryTarget(name: "SiriusMarkdownSwiftUI", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.36/SiriusMarkdownSwiftUI.xcframework.zip", checksum: "fe063ba76c1d39dcbaa094d6971b16b86e1926361febeb286ffecf13af2bb4a1"),
        .binaryTarget(name: "SiriusMarkdownMathEngine", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.36/SiriusMarkdownMathEngine.xcframework.zip", checksum: "7fd0b48eace8bc3b92c37d760317dd872ef9b200c4cff5bf01a8396bd1dce105"),
        .binaryTarget(name: "SiriusMarkdownMath", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.36/SiriusMarkdownMath.xcframework.zip", checksum: "39ae2f4d007dfa9b0a4ff83e78e61151d43bd98e3e098dda808ef92b54d7c7b7"),
        .binaryTarget(name: "SiriusMarkdownPretextSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.36/SiriusMarkdownPretextSupport.xcframework.zip", checksum: "db373bde8d9fe8311cdde913ffb3685112c9c899a50b0919bd215fc7a1ded830"),
        .binaryTarget(name: "SiriusMarkdownQuickLook", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.36/SiriusMarkdownQuickLook.xcframework.zip", checksum: "ce4bb32ef138b7373a31716c806f634976adf3af48416e3a551063d144623b29"),
        .binaryTarget(name: "SiriusMarkdownSupport", url: "https://github.com/mikhutchinson/siriusmarkdown-commercial/releases/download/0.7.36/SiriusMarkdownSupport.xcframework.zip", checksum: "4c9e85113ac35ac7caa5935c7846e95ab1212d8a734e6dd4e58b90d5ba173fc7")
    ]
)
