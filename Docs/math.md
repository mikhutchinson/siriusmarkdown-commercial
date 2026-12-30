# Native mathematics

The document and chat presets typeset inline and display mathematics by default
on macOS, iOS and visionOS. Use `$…$` or `\(…\)` for inline equations and a
standalone `$$` or `\[…\]` fence for display equations. The renderer preserves
the original LaTeX for copying and prepares semantic accessibility structure
alongside the prepared glyphs and their baseline metrics.

```markdown
The variance is $\sigma^2 = \mathbb E[(X-\mu)^2]$.

$$
\underbrace{p(\theta\mid x)}_{\text{posterior}}
= \frac{\overbrace{p(x\mid\theta)}^{\text{likelihood}}p(\theta)}
       {\int p(x\mid t)p(t)\,dt}
$$
```

Explicit math delimiters preserve underscores, asterisks and backslashes within
the equation even when CommonMark would interpret them as emphasis or escapes.
Code spans keep their literal text. Surrounding Markdown emphasis and link
context remain available to the renderer.

Prices keep their dollar signs in prose and emphasis, including unit rates
and estimates such as `Brent ~$90.49/bbl, WTI ~$81.51` and
`Pay $5 today or **$10 tomorrow**`. If the notation is ambiguous, use
`\$` for a literal dollar sign and `\(…\)` for equations beside prices.

Display equations wider than their available space use horizontal scrolling.
A paragraph containing an oversized inline equation also gains a horizontal
viewport, keeping the complete equation accessible at its native font size.
Widening the view restores ordinary paragraph layout without typesetting again.

## Equations and structure

The native engine supports fractions, roots, scripts, Greek symbols, named
operators, accents, matrices, aligned equations with multiple column pairs,
cases and nested expressions.
It also supports:

- `\underbrace` and `\overbrace`, including labels and braces inside fractions.
- `\overset`, `\underset` and `\stackrel`, with labels above or below the base.
- `\xrightarrow` and `\xleftarrow`, with native extensible shafts, upper labels
  and optional lower labels.
- `\substack` for multiline operator limits.
- `\dfrac`, `\tfrac`, `\dbinom` and `\tbinom` for explicit display or text style.
- `\cfrac` for continued fractions with display-style components.
- `\phantom` for invisible spacing and `\boldsymbol` for bold italic variables.
- `\boxed{…}` for a box around an expression. A single backslash followed
  by a line ending or tab gives the same spacing as a backslash followed by
  a space. Use `\\` for a new row in an aligned equation or matrix.
- `\operatorname` and `\operatorname*` for named operators and display limits.
- `\not` for native slash overlays, including `\not{D}`, `\not=` and `\not\in`.
- `\lvert`, `\rvert`, `\lVert` and `\rVert` for opening and closing vertical
  delimiters, including sized `\left` and `\right` pairs.
- Point-valued row gaps such as `\\[3pt]` inside matrices and aligned equations.
  Signed decimal values up to 4,096 points in magnitude are supported; other
  units retain source fallback.

Text labels retain LaTeX escaping rules: write `\text{masses \& mixing}` for a
literal ampersand. An unescaped `&` inside `\text` is an invalid alignment tab,
while `&` between cells in an aligned equation remains supported.

See the [complex mathematics example](../Examples/Fixtures/complex-math.md)
for complete inline and display expressions from physics, statistics and linear
algebra. This supported subset is not a complete TeX document processor: custom
macro definitions, package loading and arbitrary LaTeX commands are not available.
Unsupported input retains its source and increments `mathFallbackCount` in the
configuration's diagnostics recorder.

## Resolution and preparation

Default inline and display surfaces paint prepared native glyphs and rules directly
at the destination resolution. CoreText retains glyph hinting at small sizes; resizing
does not reparse or typeset the equation.

The released `MarkdownPreparedMath.image` representation also retains PNG data for
custom consumers and raster exports. That compatibility raster follows the platform
backing scale, with a minimum of 2×. For a higher-resolution raster export, prepare
with an explicit scale:

```swift
var configuration = MarkdownRendererConfiguration.document
configuration.mathRenderer = DefaultMarkdownMathRenderer(rasterizationScale: 4)
let prepared = configuration.prepare(snapshot: snapshot)
```

Scales up to 8× are supported. Increasing scale increases pixel count without
changing the equation's font size in points; dimensions round up to whole pixels.
Prepared bounds include glyph overhangs and baseline space so the image can sit
within native text without clipping. Font sizes are bounded at 512 points, and
individual rasters are bounded at 16,384 pixels per dimension and 16,777,216
pixels in total. Requests outside the supported bounds retain source fallback.

Typesetting, vector preparation, compatibility rasterization and decoding happen
during preparation. Native painting and resizing reuse immutable glyph commands,
rules and measured baselines. Vector storage and decoded pixels participate in the
bounded preparation cache; scale and typesetter identity distinguish cache entries. Preserve the
package resource bundles, including math fonts, when packaging an application.

Use `PlainMarkdownMathRenderer` when your host intentionally displays LaTeX source.

## Native vector outlines

For custom PDF, SVG or canvas drawing, `MarkdownMathEngine.preparedVector`
prepares immutable glyph and rule outlines with width, height, ascent and descent.
It returns `nil` for unsupported input so a host can preserve the source.

```swift
let formula = MarkdownMathEngine.preparedVector(
    latex: #"\frac{\eta(0)+h}{2}"#, isBlock: false, fontSize: 18
)
```

Draw `path` as a filled CoreGraphics path in baseline-relative coordinates with
positive Y pointing upward. `svgPath` uses the same coordinates. Apply the
destination's coordinate transform and fill color when drawing. Preparation
happens outside view evaluation; retain the result for resize and zoom. Native
Mermaid uses these outlines for its PDF and SVG formula labels.
