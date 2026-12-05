#!/usr/bin/env bash
# Eureka LinkedIn agent: safe, idempotent installer (no sudo, no network, no pip).
#
# Installs the 11 li-* skills (pinned copy in ../vendor/linkedin-agent-skill, upstream commit in
# UPSTREAM_COMMIT, verified against SHA256SUMS) into ~/.claude/skills/, and Samer's brand
# configuration into ~/.claude/linkedin/.
#
# Never overwrites: a file that already exists and differs is reported and left alone
# (so local edits to voice.md survive). Never touches plan.md or log.md.
#
# Usage:
#   bash eureka-ai-toolkit/linkedin/install.sh           # install what is missing
#   bash eureka-ai-toolkit/linkedin/install.sh --check   # report only, change nothing
#   bash eureka-ai-toolkit/linkedin/install.sh --quiet
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENDOR="$HERE/../vendor/linkedin-agent-skill"
CFG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SKILLS="$CFG/skills"
LI="$CFG/linkedin"
MODE="install"; QUIET=0
for a in "$@"; do
  case "$a" in
    --check) MODE="check" ;;
    --quiet) QUIET=1 ;;
    -h|--help) sed -n 2,15p "$0"; exit 0 ;;
    *) echo "Unknown option: $a" >&2; exit 2 ;;
  esac
done
say()  { [ "$QUIET" = 1 ] || echo "$@"; }
warn() { echo "[linkedin-agent] $*" >&2; }
rc=0

# 1. Integrity of the pinned copy
if ! (cd "$VENDOR" && sha256sum --quiet -c SHA256SUMS); then
  warn "vendor copy does not match SHA256SUMS; refusing to install"; exit 1
fi
say "VERIFIED     upstream $(cut -c1-10 "$VENDOR/UPSTREAM_COMMIT") (SHA256SUMS ok)"

# place SRC DEST: copy a file or folder only if DEST is absent; report if it differs
place() {
  local src="$1" dest="$2" label="$3"
  if [ -e "$dest" ]; then
    if diff -rq "$src" "$dest" >/dev/null 2>&1; then say "OK           $label"
    else warn "KEPT         $label exists and differs from the toolkit copy; left untouched ($dest)"; fi
    return
  fi
  if [ "$MODE" = "check" ]; then say "MISSING      $label"; rc=1; return; fi
  mkdir -p "$(dirname "$dest")"
  if cp -r "$src" "$dest"; then say "INSTALLED    $label"; else warn "FAILED       $label"; rc=1; fi
}

# 2. The 11 skills
for d in "$VENDOR"/skills/li-*; do
  n="$(basename "$d")"
  place "$d" "$SKILLS/$n" "skill $n"
done

# 3. Brand configuration and the Arabic guard
place "$HERE/config/voice.md"     "$LI/voice.md"     "config voice.md"
place "$HERE/config/rules.md"     "$LI/rules.md"     "config rules.md"
place "$HERE/config/workflows.md" "$LI/workflows.md" "config workflows.md"
for b in samer eureka ivein; do
  place "$HERE/config/brands/$b.md" "$LI/brands/$b.md" "brand $b.md"
done
place "$HERE/tools/arabic_guard.py" "$LI/tools/arabic_guard.py" "tool arabic_guard.py"
place "$VENDOR/templates/voice.md"  "$LI/voice.template.md"     "upstream voice template"

# 4. Python (the two li-human scripts and arabic_guard need only the standard library)
if command -v python3 >/dev/null 2>&1; then say "PYTHON       $(python3 --version 2>&1)"
else warn "python3 not found: li-human and arabic_guard scripts will not run"; rc=1; fi

[ "$MODE" = "check" ] || say "Done. Start a NEW Claude Code session to load the li-* skills."
exit $rc
