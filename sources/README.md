# sources/ — raw, immutable inputs

Drop original material here: exported articles, PDFs, notes, transcripts, a
`urls.md` list, etc. This layer is the source of truth.

**Claude reads files here but never edits or deletes them.** Knowledge derived
from a source goes into `wiki/`, never back into this folder.

To ingest a source, run `/ingest sources/<file>` (or `/ingest <url>`).
