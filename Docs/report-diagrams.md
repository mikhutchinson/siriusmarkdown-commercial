# Reports and plans

Use these four fenced blocks in ordinary Markdown. Each block stands alone.
Both SwiftUI and the browser prepare the geometry from the records inside the
fence. For a complete example, see [After dark at the observatory](../Examples/Fixtures/observatory-season.md).

## Heatmap

Compare rows against a common scale. Use a single dash for a missing observation.
A zero is a measured value and participates in the scale.

~~~heatmap
title Weekly attendance
subtitle Percentage points above or below target
columns Thu | Fri | Sat
row West dome | -3 | 0 | 9
row East dome | - | 5 | 12
~~~

Give each column a distinct name. Every row needs a label followed by one value
per column. Include at least one measured value. The figure can hold up to 20
columns and 64 rows. When the data crosses zero, equally large gains and losses
have equal color intensity. Every measured cell also shows its value.

## Waterfall

Show how individual changes lead from an opening balance to a closing balance.
A `total` displays the current balance. Later changes continue from that amount.

~~~waterfall
title Ticket allocation
start Available | 450
change Advance bookings | -360
change Group bookings | -100
total Before cancellations
change Seats returned | +25
total Open seats
~~~

This example reaches −10 before cancellations and finishes with 15 open seats.
Begin with one `start` and supply at least one `change`. Use a label alone for a
`total`, following a change. The renderer adds a final total if you omit it.
You can supply up to 64 balance records, including the start and any totals.

## Roadmap

Put parallel work in lanes. Period names can describe dates, quarters or phases.
Number periods from 1 in the order written. Ranges include both endpoints.

~~~roadmap
periods Design | Build | Launch
lane Editorial
bar 1..2 | Write the field guide
milestone 2 | Proof
lane Operations
bar 2..3 | Train the guides
milestone 3 | Open
~~~

Use up to 12 distinct periods. Each lane needs at least one bar or milestone.
A bar can cover a single period or a range. A milestone occupies one period.
Work that overlaps within a lane stacks vertically.

## Calendar

Choose a Gregorian month with a four-digit year and a two-digit month. The
week starts on Monday. The example includes a reservation spanning Sunday
and Monday and a separate event on leap day.

~~~calendar
month 2028-02
event 5..8 | Reserve the dome
event 7 | Guide rehearsal
event 29 | Season review
~~~

Each event must fall entirely within the chosen month. A range includes its
last day. Events spanning multiple weeks repeat their label on each weekly
segment. The calendar uses fixed English month and weekday names.

## Authoring and limits

- Use lowercase record names and put one record per line. Optionally begin
  with a `title` and then a `subtitle`. Blank lines and lines starting with
  `#` after trimming are ignored.
- Separate fields with `|`. Fields contain plain text, up to 128 characters
  each. A vertical bar always separates fields. Keep control characters out
  of labels.
- Write numbers with an optional sign, digits and up to three decimal places.
  Use a decimal point. The largest input magnitude is 999999999.999. Put
  units in a heading or label.
- A block accepts up to 256 records and 65,536 UTF-8 bytes. A record fits in
  2,048 bytes. Layouts exceeding 3,000 by 4,800 drawing units fall back to
  source.
- During streaming, a preview can show complete lines while the source view
  retains the unfinished line. On completion, unsupported or invalid input
  keeps the full fence contents available as code. These blocks use their own
  syntax, separate from Mermaid.

Native hosts can set `mermaidRenderer` to `nil` to display these fences as
code. The code policy applies before diagram preparation. Browser hosts use
the [diagram worker and viewer](web-page-api.md).
