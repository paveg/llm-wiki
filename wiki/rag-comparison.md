---
title: RAG Comparison
updated: 2026-06-05
tags: [pattern, rag]
sources: [../sources/llm-wiki-pattern.md]
---

# RAG Comparison

How the [LLM Wiki Pattern](./llm-wiki-pattern.md) differs from standard
retrieval-augmented generation.

| | Standard RAG | LLM Wiki |
| :-- | :-- | :-- |
| When knowledge is assembled | Per query, from raw fragments | Once, then maintained |
| Cross-references | Re-discovered each time | Already present in pages |
| Artifact | Ephemeral retrieval context | Persistent, compounding wiki |

The trade-off: the wiki front-loads synthesis work (ingest) to make every later
query cheap and consistent, whereas RAG defers all work to query time.

## Related

- [LLM Wiki Pattern](./llm-wiki-pattern.md) — the pattern this page contrasts with RAG.
