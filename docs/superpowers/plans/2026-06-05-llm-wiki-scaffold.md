# LLM Wiki Scaffold Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a reusable, theme-agnostic scaffold for the LLM Wiki pattern — three-layer separation (sources / wiki / schema), `/ingest` and `/lint` commands, a `wiki-query` skill, a self-documenting seed sample, and a structural verification check.

**Architecture:** A git-tracked Markdown repository. `sources/` holds immutable raw inputs Claude only reads; `wiki/` is the LLM-written knowledge layer and the Obsidian vault root; `CLAUDE.md` is the schema defining conventions. Operations live in `.claude/` (commands + skill). A Bash checker enforces link integrity and index coverage and serves as the project's executable test.

**Tech Stack:** Markdown, git, Bash (`bash` + `grep`/`find`/`sed`), Claude Code commands & skills. No application runtime, no package manager.

**Reference spec:** `docs/superpowers/specs/2026-06-05-llm-wiki-scaffold-design.md`

---

## File Structure

Created by this plan:

| Path | Responsibility |
| :-- | :-- |
| `README.md` | Human-facing: what/why, directory map, usage of ingest/query/lint, Obsidian note, how to remove the seed sample |
| `CLAUDE.md` | Schema: layer invariants, page/link/index/log conventions, operation workflows |
| `.gitignore` | Ignore OS cruft and Obsidian workspace-local cache |
| `sources/README.md` | Explains the immutable raw-source layer |
| `sources/llm-wiki-pattern.md` | Seed source: summary of the Karpathy gist with source URL |
| `wiki/index.md` | Category-organized catalog of wiki pages |
| `wiki/log.md` | Append-only chronological record |
| `wiki/llm-wiki-pattern.md` | Seed page: the 3 layers / 3 operations; Related → rag-comparison |
| `wiki/rag-comparison.md` | Seed page: contrast with RAG; Related → llm-wiki-pattern |
| `.claude/commands/ingest.md` | `/ingest <path\|url>` command definition |
| `.claude/commands/lint.md` | `/lint` command definition |
| `.claude/skills/wiki-query/SKILL.md` | Context-triggered query skill |
| `scripts/check-wiki.sh` | Structural verification: link resolution + index coverage |

Build order rationale: the checker (Task 1) is written first and must FAIL on the empty repo, then the schema and structure (Tasks 2–3), then the seed sample that makes the checker PASS (Task 4), then the operations (Tasks 5–7), then human docs (Task 8).

---

## Task 1: Structural checker (the executable test)

**Files:**
- Create: `scripts/check-wiki.sh`

The checker is the RED/GREEN axis for this Markdown project. It validates two invariants over `wiki/`:
1. Every relative Markdown link `[text](./foo.md)` (or `[text](foo.md)`) in any `wiki/*.md` resolves to an existing file.
2. Every `wiki/*.md` topic page (excluding `index.md` and `log.md`) is referenced at least once from `index.md`.

- [ ] **Step 1: Write the checker script**

Create `scripts/check-wiki.sh`:

```bash
#!/usr/bin/env bash
# Structural check for the LLM Wiki: link resolution + index coverage.
# Exit 0 = all good. Exit 1 = at least one violation (details on stderr).
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
wiki_dir="$repo_root/wiki"
index="$wiki_dir/index.md"
err_file="$repo_root/.check-wiki.err"
rm -f "$err_file"

if [ ! -d "$wiki_dir" ]; then
  echo "FAIL: wiki/ directory does not exist" >&2
  exit 1
fi
if [ ! -f "$index" ]; then
  echo "FAIL: wiki/index.md does not exist" >&2
  exit 1
fi

# (1) Link resolution: every relative .md link target must exist.
# Match [text](target.md); capture the target. Skips anchored links by design.
link_re='\[[^]]*\]\(([^)]+\.md)\)'
while IFS= read -r md; do
  grep -oE "$link_re" "$md" 2>/dev/null | sed -E "s/$link_re/\1/" | while IFS= read -r target; do
    case "$target" in
      http://*|https://*) continue ;;
    esac
    target_dir="$(dirname "$target")"
    base="$(basename "$target")"
    if resolved_dir="$(cd "$(dirname "$md")" && cd "$target_dir" 2>/dev/null && pwd)"; then
      [ -f "$resolved_dir/$base" ] && continue
    fi
    echo "FAIL: broken link in $(basename "$md"): $target" >&2
    echo "broken" >> "$err_file"
  done
done < <(find "$wiki_dir" -name '*.md' -type f)

# (2) Index coverage: every topic page is referenced from index.md.
status=0
while IFS= read -r page; do
  base="$(basename "$page")"
  case "$base" in
    index.md|log.md) continue ;;
  esac
  if ! grep -qF "$base" "$index"; then
    echo "FAIL: $base is not referenced in index.md" >&2
    status=1
  fi
done < <(find "$wiki_dir" -maxdepth 1 -name '*.md' -type f)

if [ -f "$err_file" ]; then
  rm -f "$err_file"
  status=1
fi

if [ "$status" -eq 0 ]; then
  echo "OK: all wiki links resolve and index.md covers every topic page"
fi
exit "$status"
```

- [ ] **Step 2: Make it executable and run it against the empty repo (expect FAIL)**

Run:
```bash
chmod +x scripts/check-wiki.sh && ./scripts/check-wiki.sh; echo "exit=$?"
```
Expected: FAIL — `wiki/ directory does not exist`, `exit=1`. This is the RED state: nothing exists yet.

- [ ] **Step 3: Commit**

```bash
git add scripts/check-wiki.sh
git commit -m "test: add structural wiki checker (link resolution + index coverage)"
```

---

## Task 2: Schema (CLAUDE.md)

**Files:**
- Create: `CLAUDE.md`

This is the heart of the pattern: the conventions Claude follows to maintain the wiki. Keep it operational and concise. (The outer fence below is four backticks so the inner ```` ``` ```` blocks render literally — write the file with normal three-backtick fences.)

- [ ] **Step 1: Write CLAUDE.md**

Create `CLAUDE.md`:

````markdown
# LLM Wiki — Schema

This repository is an LLM Wiki: an LLM incrementally builds and maintains a
persistent Markdown wiki instead of re-reading raw sources on every question.
Knowledge is compiled once and kept current, so cross-references compound.

## Layers (invariants)

- `sources/` — raw, immutable inputs. **Read only. Never edit or delete files here.**
- `wiki/` — the knowledge layer. **Claude is the writer.** Create and maintain pages,
  the index, and the log here.
- `CLAUDE.md` — this schema. Conventions live here, not in scattered prose.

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

Append-only, newest first. Each entry uses a parseable timestamp and operation:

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
````

- [ ] **Step 2: Commit**

```bash
git add CLAUDE.md
git commit -m "feat: add LLM Wiki schema (CLAUDE.md)"
```

---

## Task 3: Directory structure + source layer

**Files:**
- Create: `sources/README.md`
- Create: `wiki/index.md` (skeleton)
- Create: `wiki/log.md` (skeleton)

- [ ] **Step 1: Write sources/README.md**

Create `sources/README.md`:

```markdown
# sources/ — raw, immutable inputs

Drop original material here: exported articles, PDFs, notes, transcripts, a
`urls.md` list, etc. This layer is the source of truth.

**Claude reads files here but never edits or deletes them.** Knowledge derived
from a source goes into `wiki/`, never back into this folder.

To ingest a source, run `/ingest sources/<file>` (or `/ingest <url>`).
```

- [ ] **Step 2: Write the index.md skeleton**

Create `wiki/index.md`:

```markdown
# Wiki Index

A catalog of every page, organized by category. Each page links to the others
it relates to; this index is the top-level entry point.

## Meta

<!-- pages describing this wiki and its patterns -->
```

- [ ] **Step 3: Write the log.md skeleton**

Create `wiki/log.md`:

```markdown
# Log

Append-only, newest first. Each entry: `## <timestamp> — <operation>: <target>`.
```

- [ ] **Step 4: Run the checker (expect PASS — index coverage is vacuously satisfied)**

Run:
```bash
./scripts/check-wiki.sh; echo "exit=$?"
```
Expected: PASS — `OK: all wiki links resolve and index.md covers every topic page`, `exit=0`. There are no topic pages yet, so coverage is vacuously satisfied and there are no links to break.

- [ ] **Step 5: Commit**

```bash
git add sources/README.md wiki/index.md wiki/log.md
git commit -m "feat: add source layer and wiki navigation skeletons"
```

---

## Task 4: Seed sample (drives the checker to a non-trivial PASS)

**Files:**
- Create: `sources/llm-wiki-pattern.md`
- Create: `wiki/llm-wiki-pattern.md`
- Create: `wiki/rag-comparison.md`
- Modify: `wiki/index.md` (add both pages under Meta)
- Modify: `wiki/log.md` (add one ingest entry)

- [ ] **Step 1: Write the seed source**

Create `sources/llm-wiki-pattern.md`:

```markdown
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
```

- [ ] **Step 2: Write the first wiki page**

Create `wiki/llm-wiki-pattern.md`:

```markdown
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
```

- [ ] **Step 3: Write the second wiki page**

Create `wiki/rag-comparison.md`:

```markdown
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
```

- [ ] **Step 4: Update index.md to cover both pages**

Replace the `## Meta` section of `wiki/index.md` so it reads:

```markdown
## Meta

- [LLM Wiki Pattern](./llm-wiki-pattern.md) — the knowledge-base pattern this repo implements.
- [RAG Comparison](./rag-comparison.md) — how the pattern differs from standard RAG.
```

- [ ] **Step 5: Add the ingest log entry**

Add to `wiki/log.md` immediately under the intro line (newest first):

```markdown

## 2026-06-05 12:00 — ingest: sources/llm-wiki-pattern.md

- Created wiki/llm-wiki-pattern.md and wiki/rag-comparison.md (mutually linked).
- Listed both under Meta in wiki/index.md.
```

- [ ] **Step 6: Run the checker (expect a non-trivial PASS)**

Run:
```bash
./scripts/check-wiki.sh; echo "exit=$?"
```
Expected: PASS — `OK: all wiki links resolve and index.md covers every topic page`, `exit=0`. Now it is meaningful: two pages, four cross-links, full index coverage.

- [ ] **Step 7: Negative check — prove the checker catches a break**

Run (temporarily break a link, confirm FAIL, then restore). This uses macOS `sed -i ''`; on Linux use `sed -i` with no `''` argument:
```bash
cp wiki/rag-comparison.md /tmp/rag-backup.md
sed -i '' 's#\./llm-wiki-pattern\.md#./does-not-exist.md#g' wiki/rag-comparison.md
./scripts/check-wiki.sh; echo "exit=$?"
cp /tmp/rag-backup.md wiki/rag-comparison.md
./scripts/check-wiki.sh; echo "exit=$?"
```
Expected: first run FAIL with `broken link in rag-comparison.md: ./does-not-exist.md`, `exit=1`; second run PASS, `exit=0`.

- [ ] **Step 8: Commit**

```bash
git add sources/llm-wiki-pattern.md wiki/llm-wiki-pattern.md wiki/rag-comparison.md wiki/index.md wiki/log.md
git commit -m "feat: add self-documenting seed sample"
```

---

## Task 5: /ingest command

**Files:**
- Create: `.claude/commands/ingest.md`

- [ ] **Step 1: Write the command**

Create `.claude/commands/ingest.md`:

```markdown
---
description: Ingest a source into the wiki (create/update pages, index, log)
argument-hint: <path-or-url>
---

Ingest the source: `$ARGUMENTS`

Follow the schema in `CLAUDE.md`. Steps:

1. Read the source. If it is a URL, fetch it; if a path under `sources/`, read it.
   If it is a URL the user wants to keep, save a copy/summary under `sources/`
   first — never write knowledge into `sources/` beyond preserving the raw input.
2. Identify the key takeaways. Briefly summarize them for the user.
3. For each takeaway, create or update the relevant `wiki/<topic>.md` page using
   the page conventions (frontmatter + body + `## Related`). Prefer updating an
   existing page over creating a near-duplicate.
4. Maintain cross-links: add reciprocal links in the `## Related` sections of
   pages that now relate.
5. Update `wiki/index.md` so every new or changed page is listed under a category.
6. Append an entry to `wiki/log.md` (newest first) recording what changed.
7. Run `./scripts/check-wiki.sh` and confirm it exits 0. Fix any reported issue.
8. Report the pages created/updated and the log entry to the user.

Never edit or delete files under `sources/` other than adding the raw input.
```

- [ ] **Step 2: Verify the command file is well-formed**

Run:
```bash
head -5 .claude/commands/ingest.md
```
Expected: shows the YAML frontmatter (`---`, `description:`, `argument-hint:`, `---`).

- [ ] **Step 3: Commit**

```bash
git add .claude/commands/ingest.md
git commit -m "feat: add /ingest command"
```

---

## Task 6: /lint command

**Files:**
- Create: `.claude/commands/lint.md`

- [ ] **Step 1: Write the command**

Create `.claude/commands/lint.md`:

```markdown
---
description: Health-check the wiki (contradictions, stale claims, orphans, links)
---

Lint the wiki under `wiki/`. Follow the schema in `CLAUDE.md`.

1. Run `./scripts/check-wiki.sh` first for the mechanical checks (broken links,
   index coverage). Report its output.
2. Read the wiki pages and additionally check for issues the script cannot:
   - **Contradictions** — two pages asserting incompatible facts.
   - **Stale claims** — `updated` dates far in the past, or content the latest
     sources supersede.
   - **Orphaned pages** — pages with no inbound links from any other page
     (distinct from index coverage; a page can be in the index yet unlinked).
   - **Missing cross-references** — pages that clearly relate but don't link.
3. Present findings classified as CRITICAL / IMPORTANT / LOW. Propose a concrete
   fix for each (state whether it's a root-cause fix or a workaround).
4. After applying any fixes the user approves, re-run `./scripts/check-wiki.sh`
   and append a `lint` entry to `wiki/log.md`.
```

- [ ] **Step 2: Verify the command file is well-formed**

Run:
```bash
head -3 .claude/commands/lint.md
```
Expected: shows the YAML frontmatter opening with `---` and a `description:` line.

- [ ] **Step 3: Commit**

```bash
git add .claude/commands/lint.md
git commit -m "feat: add /lint command"
```

---

## Task 7: wiki-query skill

**Files:**
- Create: `.claude/skills/wiki-query/SKILL.md`

- [ ] **Step 1: Write the skill**

Create `.claude/skills/wiki-query/SKILL.md`:

```markdown
---
name: wiki-query
description: Use when the user asks a question that the wiki under wiki/ could answer — search wiki pages (not raw sources), synthesize a cited answer, and file valuable answers back into the wiki.
---

# Wiki Query

When the user asks something the wiki may already cover, answer from the wiki.

## Process

1. Search `wiki/*.md` for relevant pages (start from `wiki/index.md`). Do **not**
   read from `sources/` — the wiki is the answer layer.
2. Synthesize an answer. Cite the pages you used as Markdown links, e.g.
   `(see [LLM Wiki Pattern](wiki/llm-wiki-pattern.md))`.
3. If the wiki does not cover the question, say so plainly and offer to `/ingest`
   a source that would.
4. If the answer is valuable and not yet captured, offer to file it back: update
   or create the relevant page (per `CLAUDE.md` conventions), refresh `index.md`
   and cross-links, and append a `query` entry to `wiki/log.md`.
5. After any wiki edit, run `./scripts/check-wiki.sh` and confirm it exits 0.

Answer formats can vary (prose, tables, lists) — match the question.
```

- [ ] **Step 2: Verify the skill frontmatter (name + description present)**

Run:
```bash
head -4 .claude/skills/wiki-query/SKILL.md
```
Expected: frontmatter with `name: wiki-query` and a `description:` that starts with "Use when".

- [ ] **Step 3: Commit**

```bash
git add .claude/skills/wiki-query/SKILL.md
git commit -m "feat: add wiki-query skill"
```

---

## Task 8: Human docs + .gitignore

**Files:**
- Create: `README.md`
- Create: `.gitignore`

- [ ] **Step 1: Write .gitignore**

Create `.gitignore`:

```gitignore
# OS
.DS_Store

# Obsidian workspace-local cache (keep the vault, drop per-machine state)
wiki/.obsidian/workspace*.json
wiki/.obsidian/cache

# scratch
.check-wiki.err
```

- [ ] **Step 2: Write README.md**

(The outer fence below is four backticks so the inner ```` ``` ```` blocks render literally — write the file with normal three-backtick fences.)

Create `README.md`:

````markdown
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
Confirms every wiki link resolves and `index.md` lists every topic page.

## Obsidian (optional)

Open the `wiki/` folder as an Obsidian vault. Standard Markdown links resolve in
the graph and backlinks panels — no `[[wikilink]]` syntax required.

## Starting your own wiki

This repo ships a seed sample (the LLM Wiki pattern itself) to demonstrate
structure. To start a real wiki, delete the sample and reset the navigation:

```bash
rm sources/llm-wiki-pattern.md wiki/llm-wiki-pattern.md wiki/rag-comparison.md
# then clear the Meta entries in wiki/index.md and reset wiki/log.md
```

Adapt the categories in `wiki/index.md` and the conventions in `CLAUDE.md` to
your domain.
````

- [ ] **Step 3: Run the checker one final time**

Run:
```bash
./scripts/check-wiki.sh; echo "exit=$?"
```
Expected: PASS, `exit=0`.

- [ ] **Step 4: Commit**

```bash
git add README.md .gitignore
git commit -m "docs: add README and .gitignore"
```

---

## Final verification

- [ ] **Run the full structural check and show output + exit code**

```bash
./scripts/check-wiki.sh; echo "exit=$?"
```
Expected: `OK: all wiki links resolve and index.md covers every topic page`, `exit=0`.

- [ ] **Confirm the tracked tree matches the spec**

```bash
git ls-files | sort
```
Expected: exactly the files in the File Structure table, plus the spec and this plan under `docs/superpowers/`.

- [ ] **Manual review (cannot be automated):** Read `CLAUDE.md`, the two commands,
  and the skill. Confirm the ingest/query/lint workflows are coherent and that the
  `sources/` immutability invariant is stated in every place Claude might write.
```
