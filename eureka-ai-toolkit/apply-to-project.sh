#!/usr/bin/env bash
# Eureka AI Toolkit - add the toolkit to another project (existing or new).
#
#   bash eureka-ai-toolkit/apply-to-project.sh /path/to/other-project
#
# What it does (all idempotent, nothing is overwritten):
#   1. Copies this eureka-ai-toolkit/ folder into the project (skipped if present).
#   2. Installs the Cloudflare security-audit skill into <project>/.claude/skills/
#      from its PINNED commit, verifying the commit before copying
#      (skipped if the skill folder already exists).
#   3. Adds the Eureka section to <project>/CLAUDE.md between markers:
#      creates the file if missing, appends if the file exists without the
#      section, and leaves it alone if the section is already there.
# It never runs git commit/push, never edits application code, and never
# touches .claude/settings.json.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-}"
[ -n "$TARGET" ] && [ -d "$TARGET" ] || { echo "Usage: $0 /path/to/project" >&2; exit 2; }
TARGET="$(cd "$TARGET" && pwd)"

CF_REPO="https://github.com/cloudflare/security-audit-skill.git"
CF_SHA="c1c8a8c1471069fb0e188eeaff69b8e8db6564a8"
BEGIN="<!-- EUREKA-AI-TOOLKIT:BEGIN -->"
END="<!-- EUREKA-AI-TOOLKIT:END -->"

# 1. Toolkit folder
if [ "$SRC" = "$TARGET/eureka-ai-toolkit" ] || [ -d "$TARGET/eureka-ai-toolkit" ]; then
  echo "SKIP   eureka-ai-toolkit/ already present"
else
  cp -R "$SRC" "$TARGET/eureka-ai-toolkit" && echo "ADDED  eureka-ai-toolkit/"
fi

# 2. Cloudflare security-audit skill at a pinned commit
DEST="$TARGET/.claude/skills/security-audit"
if [ -d "$DEST" ]; then
  echo "SKIP   .claude/skills/security-audit already present"
else
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
  git -C "$TMP" init -q
  git -C "$TMP" fetch -q --depth 1 "$CF_REPO" "$CF_SHA"
  git -C "$TMP" checkout -q FETCH_HEAD
  got="$(git -C "$TMP" rev-parse HEAD)"
  [ "$got" = "$CF_SHA" ] || { echo "ABORT  security-audit commit mismatch ($got)" >&2; exit 1; }
  mkdir -p "$TARGET/.claude/skills"
  cp -R "$TMP/skills/security-audit" "$DEST"
  cp "$TMP/LICENSE" "$DEST/LICENSE"   # MIT notice must travel with the copy
  echo "ADDED  .claude/skills/security-audit @ ${CF_SHA:0:10}"
fi

# 3. CLAUDE.md section (never overwrites existing instructions)
SECTION="$SRC/CLAUDE.section.md"
CM="$TARGET/CLAUDE.md"
if [ -f "$CM" ] && grep -qF "$BEGIN" "$CM"; then
  echo "SKIP   CLAUDE.md already has the Eureka section"
elif [ -f "$CM" ]; then
  { printf '\n'; cat "$SECTION"; } >> "$CM" && echo "APPEND CLAUDE.md (existing content kept)"
else
  cp "$SECTION" "$CM" && echo "ADDED  CLAUDE.md"
fi

echo
echo "Next: review the changes with 'git -C \"$TARGET\" status', commit them,"
echo "then run:  bash \"$TARGET/eureka-ai-toolkit/setup.sh\"   (once per computer)"
