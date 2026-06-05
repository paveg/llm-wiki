---
title: LLM Wiki Pattern
updated: 2026-06-05
tags: [pattern, knowledge-base]
sources: [../sources/llm-wiki-pattern.md]
---

# LLM Wiki Pattern

A knowledge-base pattern where an LLM incrementally builds and maintains a
persistent Markdown wiki, rather than retrieving raw document fragments on each
query. Knowledge is compiled once and kept current, so connections accumulate
instead of being re-derived.

## Three layers

- **Raw sources** — immutable inputs the LLM reads but never edits.
- **The wiki** — LLM-written Markdown pages, the index, and the log.
- **The schema** — conventions for structure and workflows (here, `CLAUDE.md`).

## Three operations

- **Ingest** — read a source and update the relevant pages, index, and log.
- **Query** — answer from wiki pages with citations; file valuable answers back.
- **Lint** — surface contradictions, stale claims, orphans, and broken links.

## Why not plain RAG

See [RAG Comparison](./rag-comparison.md) — the wiki is a persistent, compounding
artifact, so the cross-references are already there at query time.

## Related

- [RAG Comparison](./rag-comparison.md) — how this differs from retrieval-per-query.
