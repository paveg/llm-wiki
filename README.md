# llm-wiki

A reusable scaffold for the **LLM Wiki** pattern: an LLM incrementally builds and
maintains a persistent Markdown wiki instead of re-reading raw sources on every
question. Knowledge is compiled once and kept current, so cross-references
compound over time. (Pattern by Andrej Karpathy —
https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f.)

## Layout

```
sources/   raw, immutable inputs — Claude reads, never edits
wiki/      LLM-written knowledge layer (also the Obsidian vault root)
  index.md   category catalog
  log.md     append-only chronology
CLAUDE.md  schema: conventions Claude follows to maintain the wiki
scripts/   check-wiki.sh — structural verification
.claude/   /ingest, /lint commands and the wiki-query skill
```

## Operations

- **Ingest** — `/ingest sources/<file>` or `/ingest <url>`: read a source and
  update the relevant pages, the index, and the log.
- **Query** — just ask. The `wiki-query` skill answers from wiki pages with
  citations and can file valuable answers back.
- **Lint** — `/lint`: report contradictions, stale claims, orphans, and broken
  links; propose fixes.

## Verify

```bash
./scripts/check-wiki.sh
```
Confirms links resolve, `index.md` lists every topic page, and pages and log
follow `CLAUDE.md`. CI runs it on every PR.

## Obsidian (optional)

Open the `wiki/` folder as an Obsidian vault. Standard Markdown links resolve in
the graph and backlinks panels — no `[[wikilink]]` syntax required.
