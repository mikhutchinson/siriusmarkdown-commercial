# SiriusMarkdown documentation

Start with the [package quick start](../README.md), then choose a guide:

- [Browser package and playground](https://siriusmarkdown.com/docs/browser/): the
  separate browser/WASM distribution, shared-engine version provenance, selection, copy, hosting
  and browser limits.
- [Installation and packaging](installation.md): binaries, platform slices and resources.
- [Preparing documents](Document-Preparation.md): reuse, windows and cancellation.
- [Streaming](streaming.md): append text and insert native content.
- [Web page API](web-page-api.md): worker integration, source-backed image editing,
  prepared figure wrapping, readable table printing, resource policies and recovery.
- [Document interactions](document-interactions.md): selection, Find, links, copy and export.
- [Figures and video](media.md)
- [Native mathematics](math.md): equation syntax, supported notation and raster resolution.
- [Network diagrams](network.md) show weighted relationships between people, services and other groups.
- [Reports and plans](report-diagrams.md) cover heatmaps, waterfall charts, roadmaps and calendars.
- [Native diagrams](Native-Mermaid.md): supported families, flowchart labels and fallbacks.
- [Compact tables and page columns](publication-layout.md): typography and explicit export layout.
- [Quick Look](QuickLook.md): embedding a native macOS preview extension.
- [Architecture](architecture.md): products, configuration and host responsibilities.
- [Performance](performance.md): reuse preparation and diagnose your application's workload.
- [Integration checklist](validation.md): policies, interaction and export.

## API reference

Browse the [public API reference](https://siriusmarkdown.com/api/documentation/siriusmarkdown/).
It covers SDK declarations, protocol requirements and SiriusMarkdown’s default
implementations. Native view pages link to Apple’s
[SwiftUI View reference](https://developer.apple.com/documentation/swiftui/view)
for standard inherited modifiers. Those modifiers remain available on SDK views.

Standard `.swiftinterface` files accompany each XCFramework platform slice.
They describe the public declarations for that SDK version.
