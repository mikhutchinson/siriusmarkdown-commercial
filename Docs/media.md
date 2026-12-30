# Figures and video attachments

Markdown images can carry width, alignment, caption, description, and wrapping
attributes. See [image interaction and wrapping](document-interactions.md#contextual-image-editing)
for responsive layout and host-owned edits. Native HTML figures share image and
caption preparation; arbitrary CSS layout is not interpreted.

## Previews and animation

Use image syntax to display a preview. Ordinary links open through the host's
[link action](document-interactions.md#link-menus). For example, a linked
preview can open the original document.

```markdown
![Map](map.svg)
[![First page](report.pdf)](report.pdf)
![Progress](progress.gif)
```

The native default resolver accepts public HTTPS images. To include relative
files, set both `imagePolicy` and `imageResolver` to the same
`DefaultMarkdownImageResolver(documentURL:)`. Sanitized HTML images share
this path. Embedded HTML viewers and raw SVG markup remain disabled.

- SVG files support a static subset with shapes, paths, groups, transforms,
  solid fills and strokes, and basic text. The input must be UTF-8 and at most
  1 MiB. Scripts, external references, embedded images, document type declarations
  and unsupported drawing features leave a placeholder.
- PDF previews show the first page with its crop and rotation. Encrypted PDFs
  are unavailable. Previews contain no interactive document actions.
- Both previews are PNG images with a maximum edge of 2,048 pixels. Use the
  `.svg` or `.pdf` extension for local files. HTTPS responses must declare
  `image/svg+xml` or `application/pdf`. The document and preview must each
  fit the resolver's byte limit, with a maximum input size of 8 MiB.
- GIF, animated PNG and animated WebP play on Mac, iPhone and iPad where
  ImageIO supports the sequence. The native hosts use per-frame delays and
  loop counts. Reduce Motion shows the first frame. To pause all pictures
  in a view, apply `.markdownImageAnimationEnabled(false)`. Passing `true`
  still respects the system setting. The default limit is 64
  frames and 16,777,216 pixels across the full canvases. Remote loaders can
  specify a smaller `maximumFrames`, including 1 to refuse animation.

The default remote loader allows 8 MiB, 8,192 pixels per edge and 16,777,216
decoded pixels. It accepts PNG, JPEG, GIF and WebP, including the APNG media
type. Copying Markdown preserves the original image reference.

## Local raster images

Hosts can assign `LocalMarkdownImageResolver` as both the image policy and
resolver to allow relative raster paths in a document. It resolves the host's
chosen directory to its filesystem path, including roots such as
`/private/tmp` on macOS. Relative image paths cannot traverse above that
directory or follow symlinks. Local rasters can be PNG, JPEG, GIF, WebP or
single-frame TIFF. The defaults allow 8 MiB of input, 12,000 pixels per edge
and 50 million pixels for a still image.

On macOS, a tall inline image in the CoreText painted renderer increases only
the height of its own row. A host can clip a message preview without pushing
the preceding text below the clip. The image and nearby text retain their
authored selection and copy ranges.

## Local video

The SDK can present a prepared video attachment on macOS, iOS/iPadOS and visionOS.
A host supplies it through `MarkdownImageResolver` as
`MarkdownPreparedImageSource.video(url:poster:aspectRatio:)`. Use a standalone
Markdown image reference for a video block, for example:

```markdown
![Launch sequence](media/launch.mov){width=70% caption="A local recording."}
```

The default image resolver does not turn movie paths into playable attachments.
Your resolver must authorize the source and provide a file URL that the host can
access. `LocalMarkdownVideoResolver(documentURL:limits:)` can prepare a poster
for a document-relative video. It refuses absolute paths, parent traversal and
remote URLs. Its default poster preparation bounds are 256 MiB of input and
2,048 pixels per poster dimension. A missing or unreadable poster retains a
16:9 fallback box; a fallback poster does not establish that playback will work.

The prepared block reserves its aspect ratio as the viewport changes. The native
player opens the supplied URL only after the reader asks to play. It does not
autoplay. Captions and image-interaction hooks remain available. The host retains
file authorization and access for playback, and must validate any source changes
before publishing an attachment.

The SDK does not provide remote-video fetching. For printing, a prepared poster
is a static image; the PDF does not contain playback controls or embedded media.
