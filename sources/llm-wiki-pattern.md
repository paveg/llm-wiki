# Source: LLM Wiki Pattern

Origin: https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f

Andrej Karpathy describes an alternative to RAG. Instead of retrieving document
fragments on every query, an LLM incrementally builds and maintains a persistent
wiki — a compounding artifact whose cross-references are already in place.

Three layers: raw sources (immutable), the wiki (LLM-generated Markdown), and a
schema document defining conventions. Three operations: ingest (read a source,
update ~10-15 pages), query (search wiki pages, synthesize cited answers, file
results back), and lint (find contradictions, stale claims, orphans, missing
cross-references). Navigation rests on index.md (category catalog) and log.md
(append-only chronology). Obsidian is a suggested frontend; the substrate is
plain Markdown under git.
