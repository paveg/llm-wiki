# LLM Wiki Scaffold — Design

Date: 2026-06-05
Status: Approved (pending implementation)
Reference: [Karpathy, "LLM Wiki"](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)

## Purpose

Build a reusable, theme-agnostic scaffold for the LLM Wiki pattern: an LLM
incrementally builds and maintains a persistent Markdown wiki instead of
re-retrieving raw documents on every query (the RAG alternative). Knowledge is
compiled once and kept current, so cross-references compound over time.

This repository is a **general scaffold**: empty `sources/` and `wiki/` for real
use, seeded with one demonstrative sample that can be removed or relocated.

## Scope

In scope:

- Directory layout enforcing the three-layer separation
- `CLAUDE.md` schema defining maintenance conventions
- `/ingest` and `/lint` slash commands; a `wiki-query` skill
- Seed sample demonstrating cross-links, index categorization, and the log
- `README.md` (human-facing) and a structural verification step

Out of scope (YAGNI):

- Domain-specific page templates
- Automated CI link-checking (a manual/ad-hoc Bash check suffices for a scaffold)
- Visualization tooling beyond noting Obsidian compatibility

## Architecture — Three Layers

```
llm-wiki/
├── README.md              # human-facing: what / why / usage / Obsidian setup
├── CLAUDE.md              # schema: conventions Claude follows to maintain the wiki
├── .gitignore
├── sources/               # (1) Raw sources — immutable; Claude reads, never edits
│   └── README.md
├── wiki/                  # (2) LLM-maintained Markdown — also the Obsidian vault root
│   ├── index.md           #     category-organized catalog (navigation)
│   ├── log.md             #     append-only chronological record
│   └── <topic>.md         #     topic pages
└── .claude/
    ├── commands/
    │   ├── ingest.md      # /ingest <path|url>
    │   └── lint.md        # /lint
    └── skills/
        └── wiki-query/
            └── SKILL.md   # query: context-triggered
```

Layer interactions — note the arrow directions encode the invariants (Claude
reads sources but only writes the wiki; the schema governs Claude):

```mermaid
graph TD
    Human([Human]) -->|curates, asks| Claude
    Schema[CLAUDE.md<br/>schema and rules] -.->|governs| Claude
    Sources[sources/<br/>raw, immutable] -->|read only| Claude
    Claude -->|writes and maintains| Wiki[wiki/<br/>index.md, log.md, topic pages]
    Wiki -->|cited answers| Human
```

Rationale:

- **`wiki/` is the Obsidian vault root** so the graph contains only knowledge
  pages; `sources/` and `.claude/` stay out of the graph.
- **`index.md` and `log.md` live in `wiki/`** — the gist's two navigation files —
  so they cross-link and appear in the Obsidian graph.
- **Physical layer separation**: `sources/` (immutable) vs `wiki/` (mutable,
  LLM-owned) vs `CLAUDE.md` (rules). The "Claude never edits sources" invariant
  is expressed as a directory boundary, not only as prose — a mechanical
  guardrail over a soft instruction.

## Schema (CLAUDE.md) Conventions

- **Invariant**: `sources/` is read-only to Claude. Knowledge is always written
  to `wiki/`.
- **Page convention**: lightweight frontmatter (`title`, `updated`, `tags`,
  `sources`) at the top; a `## Related` section at the bottom listing related
  pages as standard Markdown links.
- **Link convention**: relative standard Markdown links `[Page name](./other.md)`.
  On rename, referrers are updated. (Chosen over `[[wikilinks]]` so links stay
  clickable on GitHub; Obsidian resolves standard Markdown links in graph and
  backlinks too, so this is the both-worlds choice.)
- **`index.md` format**: category headings → links with a one-line description.
- **`log.md` format**: append-only, parseable timestamp + operation, e.g.
  `## 2026-06-05 14:30 — ingest: <source>`.

## Operations

| Operation | Mechanism | Behavior |
| :-- | :-- | :-- |
| **ingest** | `/ingest <path\|url>` command | Read source → discuss takeaways → create/update wiki pages → update `index.md` → maintain cross-links → append to `log.md`. |
| **query** | `wiki-query` skill (context-triggered) | Search `wiki/` (not sources) → synthesize a cited answer → file valuable results back into the wiki + append to `log.md`. |
| **lint** | `/lint` command | Scan for contradictions, stale claims, orphaned pages (zero inbound links), broken links, missing cross-refs → report → propose fixes → append to `log.md`. |

`query` is a skill rather than a command so Claude auto-invokes it when the user
asks a question the wiki can answer — no `/query` prefix needed, making the wiki
a continuously-consulted knowledge layer.

Data flow — each operation touches only the layers it should; `sources/` is an
input to ingest alone, everything else reads or writes `wiki/`:

```mermaid
flowchart LR
    S[(sources/)]
    W[(wiki/)]
    ingest -->|read| S
    ingest -->|create/update pages, index, log| W
    query -->|search, then file back| W
    lint -->|scan, fix, log| W
```

## Seed Sample

The sample's subject is the LLM Wiki pattern itself — this both demonstrates the
structure and documents the repository's own design.

```
sources/llm-wiki-pattern.md   # source: summary of the Karpathy gist (with source URL)
wiki/index.md                 # categorizes llm-wiki-pattern and rag-comparison
wiki/llm-wiki-pattern.md      # explains the 3 layers / 3 operations; Related → rag-comparison
wiki/rag-comparison.md        # contrast with RAG; Related → llm-wiki-pattern
wiki/log.md                   # one initial ingest entry
```

This single sample exercises cross-linking, index categorization, and a log
append. `README.md` notes how to remove or relocate the sample before real use.

## Verification

This scaffold is Markdown plus command/skill definitions; no test framework
applies (the tdd.md exception for declarative config / templates).

- **Automatic**: a Bash check confirms every relative Markdown link in `wiki/`
  resolves to an existing file, and that `index.md` references every wiki page.
  Output and exit code are shown.
- **Manual**: dry-run `/lint` against the sample and confirm "0 orphans, 0
  contradictions"; review the `/ingest` flow for correctness.

## Future (out of scope)

- **Channel capture** — push sources/queries into a running session from a phone
  via Claude Code [channels](https://code.claude.com/docs/en/channels)
  (Telegram/Discord/iMessage). This is a session-runtime concern (a `--channels`
  launch flag plus a CLAUDE.md routing convention), not repository files, so it
  stays out of the tool-agnostic core. Revisit as a separate spec if needed.

## Open Questions

None. All design decisions resolved during brainstorming.
