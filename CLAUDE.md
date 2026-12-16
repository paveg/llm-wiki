# LLM Wiki — Schema

This repository is an LLM Wiki: an LLM incrementally builds and maintains a
persistent Markdown wiki instead of re-reading raw sources on every question.
Knowledge is compiled once and kept current, so cross-references compound.

## Layers (invariants)

- `sources/` — raw, immutable inputs. **Read only. Never edit or delete files here.**
- `wiki/` — the knowledge layer. **Claude is the writer.** Create and maintain pages,
  the index, and the log here.
- `CLAUDE.md` — this schema. Conventions live here, not in scattered prose.
- `notes/` — personal scratch (plans, drafts). Tracked in git, but **outside the
  wiki knowledge layer**: do not read, cite, or index it during query, ingest, or
  lint, and never treat its content as wiki knowledge. It is not part of the wiki
  graph and is not checked by `scripts/check-wiki.sh`.

## Page conventions

Every `wiki/<topic>.md` page starts with frontmatter and ends with Related:

```markdown
---
title: Human-Readable Title
updated: YYYY-MM-DD
tags: [tag-a, tag-b]
sources: [../sources/foo.md]
---

# Human-Readable Title

<body: synthesized knowledge, not a raw transcript>

## Related

- [Other Page](./other-page.md) — one-line reason it's related
```

## Link convention

Use standard relative Markdown links: `[Page Title](./page.md)`. They stay
clickable on GitHub and resolve in Obsidian's graph and backlinks. When you
rename a page, update every referrer. Do not use `[[wikilinks]]`.

## index.md

Category headings (`## Category`) with one bullet per page:
`- [Page Title](./page.md) — one-line description`. Every topic page must be
listed here.

## log.md

Append-only, newest first. Each entry uses a date (time optional) and an operation:

```markdown
## 2026-06-05 14:30 — ingest: sources/foo.md

- Created wiki/foo.md; updated wiki/index.md; linked from wiki/bar.md.
```

## Operations

- **Ingest** (`/ingest <path|url>`): read a source, discuss takeaways, create or
  update the relevant wiki pages, update `index.md`, maintain cross-links, and
  append to `log.md`.
- **Query** (auto, via the `wiki-query` skill): answer questions from `wiki/`
  pages (not raw sources), cite the pages used, and file valuable answers back
  into the wiki.
- **Lint** (`/lint`): report contradictions, stale claims, orphaned pages,
  broken links, and missing cross-references; propose fixes; append to `log.md`.

## Verification

Run `./scripts/check-wiki.sh` after structural changes. It must exit 0.
