#!/usr/bin/env bash
# Build the site the way CI does and compare its URLs with the live site.
# Fails if any URL that is live now would disappear after this change.
# Usage: bash .claude/skills/publish/check.sh
set -euo pipefail

SITE="https://hazriqpedia.github.io/"
cd "$(git rev-parse --show-toplevel)"
OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT

want="$(sed -n 's/.*HUGO_VERSION: *\([0-9.]*\).*/\1/p' .github/workflows/hugo.yml)"
have="$(hugo version | sed -n 's/^hugo v\([0-9.]*\).*/\1/p')"
[ "$want" = "$have" ] || echo "WARN: local Hugo $have, CI uses $want"

[ -f themes/PaperMod/theme.toml ] || git submodule update --init --recursive

hugo --gc --minify --buildFuture --baseURL "$SITE" -d "$OUT/site" --quiet

urls() { grep -o '<loc>[^<]*</loc>' | sed 's/<\/*loc>//g' | sort -u; }
urls < "$OUT/site/sitemap.xml" > "$OUT/local.txt"
curl -sf "${SITE}sitemap.xml" | urls > "$OUT/live.txt"

removed="$(comm -23 "$OUT/live.txt" "$OUT/local.txt")"
added="$(comm -13 "$OUT/live.txt" "$OUT/local.txt")"

echo "Live URLs: $(wc -l < "$OUT/live.txt" | tr -d ' ')  After change: $(wc -l < "$OUT/local.txt" | tr -d ' ')"
[ -n "$added" ] && printf 'ADDED:\n%s\n' "$added"
echo "Drafts (not published): $(grep -l "^draft *= *true" content/posts/*.md 2>/dev/null | xargs -n1 basename 2>/dev/null | tr '\n' ' ')"

if [ -n "$removed" ]; then
  printf 'FAIL - these live URLs would disappear:\n%s\n' "$removed"
  exit 1
fi
echo "OK - no existing page is removed."
