#!/usr/bin/env bash
# Build ZIP files of pinned skills for upload at claude.ai → Customize → Skills,
# so they sync to your account (Claude chat, Claude Desktop, Claude Code).
# Run setup.sh first: the ZIPs are made from the pinned, installed copies.
#
#   bash eureka-ai-toolkit/build-skill-zips.sh [output-dir] [skill ...]
# Default skills: the list in chat-skills/skills.txt (or humanizer security-audit brainstorming grilling)
set -euo pipefail
OUT="${1:-./eureka-skill-zips}"; shift || true
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEFAULT="$(cat "$HERE/chat-skills/skills.txt" 2>/dev/null | tr '\n' ' ')"
SKILLS="${*:-${DEFAULT:-humanizer security-audit brainstorming grilling}}"
CFG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
command -v zip >/dev/null 2>&1 || { echo "zip is not installed" >&2; exit 1; }
mkdir -p "$OUT"; OUT="$(cd "$OUT" && pwd)"
for s in $SKILLS; do
  # project copy first (security-audit), then pinned plugin cache
  dir=""
  [ -f "$HERE/vendor/$s/SKILL.md" ] && dir="$HERE/vendor/$s"
  [ -z "$dir" ] && [ -f "$ROOT/.claude/skills/$s/SKILL.md" ] && dir="$ROOT/.claude/skills/$s"
  if [ -z "$dir" ]; then
    f="$(grep -l -E "^name: *['\"]?$s['\"]? *$" "$CFG"/plugins/cache/eureka-ai-toolkit/*/*/SKILL.md "$CFG"/plugins/cache/eureka-ai-toolkit/*/*/skills/*/SKILL.md "$CFG"/plugins/cache/eureka-ai-toolkit/*/*/skills/*/*/SKILL.md 2>/dev/null | head -1 || true)"
    [ -n "$f" ] && dir="$(dirname "$f")"
  fi
  [ -n "$dir" ] || { echo "SKIP  $s (not found; run setup.sh first)"; continue; }
  rm -f "$OUT/$s.zip"
  stage="$(mktemp -d)"; cp -R "$dir" "$stage/$s"   # top folder must carry the skill name
  # carry the upstream license with every redistributed copy
  if [ ! -e "$stage/$s/LICENSE" ] && [ ! -e "$stage/$s/LICENSE.txt" ]; then
    for lic in "$dir/LICENSE" "$dir/../LICENSE" "$dir/../../LICENSE" "$dir/../../../LICENSE"; do
      [ -f "$lic" ] && { cp "$lic" "$stage/$s/LICENSE"; break; }
    done
  fi
  [ -e "$stage/$s/LICENSE" ] || [ -e "$stage/$s/LICENSE.txt" ] || echo "WARN  $s: no LICENSE found to include"
  (cd "$stage" && zip -qr "$OUT/$s.zip" "$s" -x '*/.*' '*/.*/*' '*/node_modules/*')   # drop repo leftovers (.github, .in_use, ...)
  rm -rf "$stage"
  echo "BUILT $OUT/$s.zip ($(du -h "$OUT/$s.zip" | cut -f1))"
done
