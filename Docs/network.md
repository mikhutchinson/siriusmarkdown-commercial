# Network diagrams

Use a `network` fence for relationships between people, services, documents or other connected items. The native reader and browser worker use the same Swift layout engine. Network syntax is independent of Mermaid.

~~~markdown
```network
title Coastal monitoring
unit messages
group sea Ocean systems
group land Land cover
anchor lead sea Field coordinator
external sites - Partner observing stations
node heat sea 850 Ocean heat
node reef sea 320 Coral stress
node soil land 580 Soil moisture
node delta land 410 River delta
lead -> heat 128
sites -> soil 45
heat -- reef 1200
reef -> delta 450
delta -- soil 610
```
~~~

## Reading the figure

Circle size reflects activity. The smallest circles retain a minimum hit area. Thicker lines carry more weight. An arrow indicates direction. The node count and group totals include only circles. Connection and weight totals include all sources.

Green lines leave the full lower edge of each named anchor above the network. The bars share a width scale based on the number of distinct destinations, with a minimum width for small groups. An external source appears in a box at lower left. Connections heading in similar directions leave the box in curved bundles. Select a destination to trace its individual connection back to the box.

Select a circle to emphasize its immediate neighbors or select a legend entry to focus that group. Select it again or tap the background to clear focus. Expand the diagram and zoom in to reveal additional labels where space permits. A node's full name remains available on inspection even when its label is hidden. In a browser, focus the figure and use the arrow keys to explore it. Escape clears focus.

The native viewer exports a vector PDF or SVG. Browser SVG exports retain the whole overview, including connections outside the current focus. Source view preserves the authored records. Text export uses the records themselves.

## Writing a network

Write one record per line. Put a name or label last, with spaces or optional surrounding double quotes. Blank lines and lines starting with `#` are ignored.

| Record | Effect |
| --- | --- |
| `title Coastal monitoring` | Adds a heading above the counts. |
| `unit messages` | Names the sum of the connection weights. Defaults to `weight`. |
| `group sea Ocean systems` | Names a group before its first use. Undeclared groups use their IDs as names. |
| `node heat sea 850 Ocean heat` | Declares an ID, group, positive activity and optional label. The default label is the ID. |
| `node buoy - 25` | Assigns a group using weighted label propagation. Explicit groups stay fixed. |
| `anchor lead sea Field coordinator` | Pins a named endpoint above the plot. Anchors can start directed connections to ordinary nodes. |
| `external sites - Partner observing stations` | Adds an optional lower-left source with the same connection rules as an anchor. |
| `heat -- reef 1200` | Connects two declared nodes. The optional weight defaults to 1. |
| `heat -> reef 45` | Connects a source to a destination. The reverse direction is distinct. |
| `updates:` | Freezes the layout inputs, including anchor widths. Subsequent records can add or increase connections between existing nodes. |

Repeated connections of the same type and direction add their weights. For large event datasets, aggregate events by endpoint pair before generating the fence. A million events can fit in a much smaller set of weighted connections.

A streaming draft displays complete lines. Finish the fence to validate the last record. Keep the node declarations and base relationships before `updates:` to preserve the layout while weights change. A completed diagram with malformed records, duplicate node IDs, unknown endpoints or self-links falls back to the original source.

The compact property form below is also accepted. It supports the named properties shown here and an optional `label`. It is a restricted line format, so avoid commas inside values.

~~~network
layout: force
cluster: team
size: activity
color: team
nodes:
  heat: {team: sea, activity: 850, label: Ocean heat}
  reef: {team: sea, activity: 320, label: Coral stress}
edges:
  heat -> reef: 1200
~~~

## Limits and integration

- A fence supports up to 2,048 ordinary nodes, eight top anchors, one external source, 24 declared groups and 16,384 distinct connections. The palette repeats after eight groups.
- Source is limited to 2 MiB, 65,536 lines and 1,024 bytes per line. IDs use letters, numbers, underscores, hyphens and periods, up to 80 UTF-8 bytes. Activity and individual weights must be between 0.000001 and 1,000,000,000.
- Long labels may appear only on selection. Keep anchor and group names short. If the fixed labels or circles cannot fit, the reader preserves the source.
- Native code policy applies before layout. Setting `mermaidRenderer` to `nil` disables both diagram surfaces. A custom Mermaid parser receives only Mermaid source.
- In a browser, supply the diagram worker and use the [page API](web-page-api.md). The renderer performs no network requests for diagram data.

Both Earth observation examples use the same 1,000 synthetic nodes in five groups.

- [Earth observation](../Examples/Fixtures/network-earth.md) connects each of the four anchors to its own group.
- [Cross-team observations](../Examples/Fixtures/network-earth-mixed.md) adds connections across groups and 154 links from the partner stations at lower left. Select that source to trace its connections through the network.
