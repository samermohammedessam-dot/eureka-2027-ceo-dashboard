#!/usr/bin/env bash
# Eureka AI Toolkit - add the toolkit to a project (existing or new).
#
#   bash apply-to-project.sh /path/to/project            # first-time setup
#   bash apply-to-project.sh /path/to/project --refresh  # update the project's toolkit copy
#
# Idempotent and non-destructive:
#   1. Copies the toolkit files into <project>/eureka-ai-toolkit/
#      (first time only; --refresh overwrites ONLY those toolkit files and prints
#      the version change, so you approve it by reviewing `git diff` before commit).
#   2. Installs the Cloudflare security-audit skill into <project>/.claude/skills/
#      from the vendored copy or its PINNED commit, with its MIT LICENSE
#      (skipped if the folder already exists).
#   3. Adds the Eureka section to <project>/CLAUDE.md between markers
#      (creates, appends, or skips; existing text is never changed).
# It never commits, pushes, edits application code, or touches .claude/settings.json.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-}"; REFRESH="${2:-}"
[ -n "$TARGET" ] && [ -d "$TARGET" ] || { echo "Usage: $0 /path/to/project [--refresh]" >&2; exit 2; }
TARGET="$(cd "$TARGET" && pwd)"
DEST_TK="$TARGET/eureka-ai-toolkit"

# Files that make up a project's toolkit copy (no docs, vendor, .git or build output)
FILES=".claude-plugin/marketplace.json setup.sh apply-to-project.sh build-skill-zips.sh
cloud-environment-setup.sh CLAUDE.section.md README.md THIRD_PARTY_NOTICES.md VERSION"

CF_REPO="https://github.com/cloudflare/security-audit-skill.git"
CF_SHA="c1c8a8c1471069fb0e188eeaff69b8e8db6564a8"
BEGIN="<!-- EUREKA-AI-TOOLKIT:BEGIN -->"

copy_toolkit() {
  for f in $FILES; do
    [ -f "$SRC/$f" ] || continue
    mkdir -p "$DEST_TK/$(dirname "$f")"; cp "$SRC/$f" "$DEST_TK/$f"
  done
  chmod +x "$DEST_TK"/*.sh
}

# 1. Toolkit copy
if [ "$SRC" = "$DEST_TK" ]; then
  echo "SKIP   running from the project's own toolkit copy"
elif [ -d "$DEST_TK" ] && [ "$REFRESH" != "--refresh" ]; then
  echo "SKIP   eureka-ai-toolkit/ already present (use --refresh to update it)"
else
  old="$(cat "$DEST_TK/VERSION" 2>/dev/null || echo none)"
  copy_toolkit
  echo "SYNCED eureka-ai-toolkit/  version $old -> $(cat "$SRC/VERSION")  (review: git diff eureka-ai-toolkit)"
fi

# 2. Cloudflare security-audit skill (pinned)
DEST="$TARGET/.claude/skills/security-audit"
if [ -d "$DEST" ]; then
  echo "SKIP   .claude/skills/security-audit already present"
else
  mkdir -p "$TARGET/.claude/skills"
  if [ -f "$SRC/vendor/security-audit/SKILL.md" ]; then
    cp -R "$SRC/vendor/security-audit" "$DEST"
  else
    TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
    git -C "$TMP" init -q
    git -C "$TMP" fetch -q --depth 1 "$CF_REPO" "$CF_SHA"
    git -C "$TMP" checkout -q FETCH_HEAD
    [ "$(git -C "$TMP" rev-parse HEAD)" = "$CF_SHA" ] || { echo "ABORT  security-audit commit mismatch" >&2; exit 1; }
    cp -R "$TMP/skills/security-audit" "$DEST"
    cp "$TMP/LICENSE" "$DEST/LICENSE"   # MIT notice must travel with the copy
  fi
  echo "ADDED  .claude/skills/security-audit @ ${CF_SHA:0:10}"
fi

# 3. CLAUDE.md section (never overwrites existing instructions)
CM="$TARGET/CLAUDE.md"
if [ -f "$CM" ] && grep -qF "$BEGIN" "$CM"; then
  echo "SKIP   CLAUDE.md already has the Eureka section (edit it by hand if CLAUDE.section.md changed)"
elif [ -f "$CM" ]; then
  { printf '\n'; cat "$SRC/CLAUDE.section.md"; } >> "$CM" && echo "APPEND CLAUDE.md (existing content kept)"
else
  cp "$SRC/CLAUDE.section.md" "$CM" && echo "ADDED  CLAUDE.md"
fi

echo
echo "Next: review with 'git -C \"$TARGET\" status' and 'git diff', commit,"
echo "then once per computer:  bash \"$DEST_TK/setup.sh\""
