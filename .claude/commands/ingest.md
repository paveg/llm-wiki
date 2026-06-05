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
