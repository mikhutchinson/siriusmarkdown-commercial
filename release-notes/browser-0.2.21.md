# SiriusMarkdown Browser 0.2.21

- Use the shared engine from native SDK 0.7.29 for faster parsing of multilingual prose, short paragraphs, styled spans and bare links.
- Keep trailing punctuation after bare links in the surrounding text. Selection and copy preserve the original source ranges.
- Export browser snapshots faster by writing text and source offsets directly into the JSON buffer. The format and escaping rules are unchanged.
