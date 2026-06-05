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
