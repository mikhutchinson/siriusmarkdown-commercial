# SiriusMarkdown Browser 0.2.23

This browser release uses the shared engine from native SDK 0.7.30.

- Keep both ends of a forward or backward selection in place when a stream updates the last paragraph or the reader changes width.
- Include newly appended paragraphs in Select All. Clear the previous copy payload when Escape, a click or an arrow key clears the selection.
- Preserve selections in relocated text and drop them when a document replacement removes the selected endpoints.
- Keep the selected part of a diagram label when a streaming update retains the same graphic.
