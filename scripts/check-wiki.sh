#!/usr/bin/env bash
# Structural check for the LLM Wiki: links, index coverage, page frontmatter and Related, log format.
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
  { grep -oE "$link_re" "$md" 2>/dev/null || true; } | sed -E "s/$link_re/\1/" | while IFS= read -r target; do
    # Only fires for links ending in .md that are absolute URLs, e.g. https://host/x.md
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

# (3) Page conventions: frontmatter fields, existing sources, a Related section.
while IFS= read -r page; do
  base="$(basename "$page")"
  case "$base" in
    index.md|log.md) continue ;;
  esac
  fm="$(awk 'NR==1 && $0!="---" {exit} NR>1 && $0=="---" {exit} NR>1 {print}' "$page")"
  for key in title updated tags sources; do
    if ! printf '%s\n' "$fm" | grep -q "^$key: "; then
      echo "FAIL: $base frontmatter lacks '$key:'" >&2
      status=1
    fi
  done
  if ! printf '%s\n' "$fm" | grep -qE '^updated: [0-9]{4}-[0-9]{2}-[0-9]{2}$'; then
    echo "FAIL: $base 'updated:' is not YYYY-MM-DD" >&2
    status=1
  fi
  srcs="$(printf '%s\n' "$fm" | sed -n 's/^sources: \[\(.*\)\]$/\1/p' | tr ',' '\n' | sed 's/^ *//; s/ *$//')"
  while IFS= read -r src; do
    [ -z "$src" ] && continue
    if [ ! -f "$wiki_dir/$src" ]; then
      echo "FAIL: $base lists missing source $src" >&2
      status=1
    fi
  done <<< "$srcs"
  if ! grep -q '^## Related$' "$page"; then
    echo "FAIL: $base has no '## Related' section" >&2
    status=1
  fi
done < <(find "$wiki_dir" -maxdepth 1 -name '*.md' -type f)

# (4) Log entries: '## YYYY-MM-DD[ HH:MM] — <operation>: <target>'.
while IFS= read -r heading; do
  if ! printf '%s\n' "$heading" | grep -qE '^## [0-9]{4}-[0-9]{2}-[0-9]{2}( [0-9]{2}:[0-9]{2})? — [a-z]+: .+'; then
    echo "FAIL: log.md heading does not match the entry format: $heading" >&2
    status=1
  fi
done < <(grep '^## ' "$wiki_dir/log.md")

if [ -f "$err_file" ]; then
  rm -f "$err_file"
  status=1
fi

if [ "$status" -eq 0 ]; then
  echo "OK: links resolve, index.md covers every page, pages and log follow CLAUDE.md"
fi
exit "$status"
