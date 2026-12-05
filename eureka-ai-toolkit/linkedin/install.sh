#!/usr/bin/env bash
# Eureka LinkedIn agent: safe, idempotent installer (no sudo, no network, no pip, no Node).
# Called by eureka-ai-toolkit/setup.sh at the start of every session; can also be run by hand.
#
# 1. Installs the 11 li-* skills (pinned copy in ../vendor/linkedin-agent-skill, verified against
#    SHA256SUMS) into ~/.claude/skills/.
# 2. Makes ~/.claude/linkedin a link to the PRIVATE folder (default: linkedin-workspace/private/,
#    git-ignored; override with EUREKA_LI_PRIVATE_DIR), seeds missing private files from
#    linkedin-workspace/private-templates/, and links the public-safe workspace into it:
#      voice.md rules.md workflows.md brands/ voice-profiles/ workspace/ tools/
#    The skills' own plan.md and log.md are therefore private files.
# 3. Adds a short LinkedIn rules block to the user-level CLAUDE.md (only if that file is absent or
#    already carries the block; an existing CLAUDE.md without the block is never edited).
#
# Never overwrites user data: anything that differs from a known shipped version is kept and reported.
# Replaced known copies are backed up to ~/.claude/backups/linkedin-migrate-<time>/ first.
#
# Usage:  bash eureka-ai-toolkit/linkedin/install.sh [--check] [--quiet]
# Env:    EUREKA_LI_WORKSPACE (default: <repo>/linkedin-workspace), EUREKA_LI_PRIVATE_DIR, CLAUDE_CONFIG_DIR
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
VENDOR="$HERE/../vendor/linkedin-agent-skill"
CFG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
SKILLS="$CFG/skills"
HOMELINK="$CFG/linkedin"
WS="${EUREKA_LI_WORKSPACE:-$HERE/../../linkedin-workspace}"
MODE="install"; QUIET=0
for a in "$@"; do
  case "$a" in
    --check) MODE="check" ;;
    --quiet) QUIET=1 ;;
    -h|--help) sed -n 2,24p "$0"; exit 0 ;;
    *) echo "Unknown option: $a" >&2; exit 2 ;;
  esac
done
say()  { [ "$QUIET" = 1 ] || echo "$@"; }
warn() { echo "[linkedin-agent] $*" >&2; }
rc=0
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$CFG/backups/linkedin-migrate-$STAMP"
backup() { mkdir -p "$BACKUP" && cp -a "$1" "$BACKUP/" && say "BACKUP       $1 -> $BACKUP/"; }

# sha256 of files shipped by earlier versions of this installer (safe to replace with links)
LEGACY_SHA="e16a89dca9e1172591d79ca49ad61c004158fd7ba6995afb13cfc6f2cbe6635d
245af62e73306ad33e318abe5fb225afa241242a67c089b750acc74bfa290d27
a43d222e50ac6327cd8514b7b15d009f2ed247033638342852973cddf6cab088
0f15204973fa871b02e17e1df0dde3edfdd5d79dea5daf7b08cc552ddd8f7ea5
0a6338e24fc9fcfc7b2286440846f7563104b4d97d542c1d6c48cf867de4cdf4
87ef535d54bbd9b785a2a2eeb2a835c905c298d30e8e4a2be96d81335d6b5a1c"
known_file() {  # $1 is a copy we shipped before, or identical to a current source
  local f="$1" h; h="$(sha256sum "$f" | cut -d' ' -f1)"
  echo "$LEGACY_SHA" | grep -qx "$h" && return 0
  for s in "$HERE/tools/arabic_guard.py" "$VENDOR/templates/voice.md" "$WS"/*.md "$WS"/brands/*.md; do
    [ -f "$s" ] && [ "$(sha256sum "$s" | cut -d' ' -f1)" = "$h" ] && return 0
  done
  return 1
}

# place SRC DEST LABEL: copy only if DEST is absent; report if it differs
place() {
  local src="$1" dest="$2" label="$3"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if diff -rq "$src" "$dest" >/dev/null 2>&1; then say "OK           $label"
    else warn "KEPT         $label differs from the toolkit copy; left untouched ($dest)"; fi
    return
  fi
  if [ "$MODE" = "check" ]; then say "MISSING      $label"; rc=1; return; fi
  mkdir -p "$(dirname "$dest")"
  if cp -r "$src" "$dest"; then say "INSTALLED    $label"; else warn "FAILED       $label"; rc=1; fi
}

# link TARGET DEST LABEL: make DEST a symlink to TARGET; replace only known copies (after backup)
link() {
  local target="$1" dest="$2" label="$3"
  if [ -L "$dest" ]; then
    if [ "$(readlink -f "$dest")" = "$(readlink -f "$target")" ]; then say "OK           $label"
    else warn "KEPT         $label links elsewhere ($(readlink "$dest")); left untouched"; fi
    return
  fi
  if [ -e "$dest" ]; then
    local ok=1 f
    if [ -d "$dest" ]; then for f in "$dest"/*; do [ -f "$f" ] && ! known_file "$f" && ok=0; done
    else known_file "$dest" || ok=0; fi
    if [ "$ok" = 0 ]; then warn "KEPT         $label has local changes; left untouched ($dest)"; rc=1; return; fi
    if [ "$MODE" = "check" ]; then say "MIGRATE      $label (known copy -> link)"; rc=1; return; fi
    backup "$dest" && rm -rf "$dest"
  elif [ "$MODE" = "check" ]; then say "MISSING      $label"; rc=1; return
  fi
  if ln -s "$target" "$dest" 2>/dev/null; then say "LINKED       $label"
  else cp -r "$target" "$dest" && warn "COPIED       $label (symlinks unavailable; edits will not persist)"; fi
}

# 1. Integrity of the pinned copy
if ! (cd "$VENDOR" && sha256sum --quiet -c SHA256SUMS); then
  warn "vendor copy does not match SHA256SUMS; refusing to install"; exit 1
fi
say "VERIFIED     upstream $(cut -c1-10 "$VENDOR/UPSTREAM_COMMIT") (SHA256SUMS ok)"

# 2. The 11 skills (unchanged upstream files)
for d in "$VENDOR"/skills/li-*; do place "$d" "$SKILLS/$(basename "$d")" "skill $(basename "$d")"; done

# 3. Workspace, private folder and ~/.claude/linkedin
if [ ! -f "$WS/voice.md" ]; then
  warn "workspace not found at $WS: skills installed, brand configuration skipped"; rc=1
else
  WS="$(cd "$WS" && pwd -P)"
  PRIV="${EUREKA_LI_PRIVATE_DIR:-$WS/private}"
  if [ "$MODE" = "check" ] && [ ! -d "$PRIV" ]; then say "MISSING      private folder $PRIV"; rc=1
  else
    mkdir -p "$PRIV" && PRIV="$(cd "$PRIV" && pwd -P)"
    # 3a. ~/.claude/linkedin -> private folder (migrating a known earlier copy)
    if [ -L "$HOMELINK" ]; then
      if [ "$(readlink -f "$HOMELINK")" = "$PRIV" ]; then say "OK           ~/.claude/linkedin -> private folder"
      else warn "KEPT         ~/.claude/linkedin links elsewhere ($(readlink "$HOMELINK")); left untouched"; rc=1; fi
    else
      if [ -d "$HOMELINK" ]; then
        unknown=""
        while IFS= read -r f; do known_file "$f" || unknown="$unknown ${f#$HOMELINK/}"; done \
          < <(find "$HOMELINK" -type f ! -type l)
        if [ "$MODE" = "check" ]; then say "MIGRATE      ~/.claude/linkedin (existing folder -> link)"; rc=1
        else
          backup "$HOMELINK"
          for rel in $unknown; do   # user data: carry it into the private folder, never overwrite
            if [ -e "$PRIV/$rel" ]; then warn "KEPT         $rel exists in both places; the old copy is in $BACKUP"; rc=1
            else mkdir -p "$(dirname "$PRIV/$rel")" && cp -a "$HOMELINK/$rel" "$PRIV/$rel" && say "MOVED        $rel -> private folder"; fi
          done
          rm -rf "$HOMELINK"
        fi
      fi
      if [ "$MODE" != "check" ] && [ ! -e "$HOMELINK" ]; then
        mkdir -p "$CFG" && ln -s "$PRIV" "$HOMELINK" && say "LINKED       ~/.claude/linkedin -> $PRIV"
      elif [ "$MODE" = "check" ] && [ ! -e "$HOMELINK" ]; then say "MISSING      ~/.claude/linkedin"; rc=1; fi
    fi
    # 3b. Inside the private folder: seed private files, link the public-safe workspace
    if [ "$MODE" != "check" ] || [ -d "$PRIV" ]; then
      for t in "$WS"/private-templates/*; do
        n="$(basename "$t")"; [ "$n" = README.md ] && continue
        [ "$n" = activity-log.md ] && n="log.md"
        place "$t" "$PRIV/$n" "private $n"
      done
      link "$WS/voice.md"     "$PRIV/voice.md"        "voice.md"
      link "$WS/rules.md"     "$PRIV/rules.md"        "rules.md"
      link "$WS/workflows.md" "$PRIV/workflows.md"    "workflows.md"
      link "$WS/brands"       "$PRIV/brands"          "brands/"
      link "$WS/voice"        "$PRIV/voice-profiles"  "voice-profiles/"
      link "$WS"              "$PRIV/workspace"       "workspace/"
      link "$HERE/tools"      "$PRIV/tools"           "tools/ (arabic_guard, privacy_check)"
      place "$VENDOR/templates/voice.md" "$PRIV/voice.template.md" "upstream voice template"
      # paths.md: the real write paths. Claude Code treats files under ~/.claude as sensitive and
      # blocks or prompts on writes there, so skills must write through these real paths instead.
      GEN="<!-- generated by eureka-ai-toolkit/linkedin/install.sh; regenerated on every run -->"
      NEWP="$GEN
# Real paths for writing (read through ~/.claude/linkedin, WRITE through these)
- Public-safe workspace (git): \`$WS/\`
- Private folder (git-ignored): \`$PRIV/\`
- li-plan's plan.md: \`$PRIV/plan.md\` · li-post/li-comment log.md: \`$PRIV/log.md\`
- Example: \`~/.claude/linkedin/workspace/records/approvals.md\` is written as \`$WS/records/approvals.md\`"
      if [ -f "$PRIV/paths.md" ] && ! head -1 "$PRIV/paths.md" | grep -qF "$GEN"; then
        warn "KEPT         paths.md was edited by hand; not regenerated"
      elif [ "$(cat "$PRIV/paths.md" 2>/dev/null)" = "$NEWP" ]; then say "OK           paths.md"
      elif [ "$MODE" = "check" ]; then say "MISSING      paths.md"; rc=1
      else printf '%s\n' "$NEWP" > "$PRIV/paths.md" && say "WROTE        paths.md (real write paths)"; fi
    fi
  fi
fi

# 4. User-level CLAUDE.md block (applies the rules in every project)
UCM="$CFG/CLAUDE.md"; BLOCK="$HERE/user-claude-block.md"; BEGIN="<!-- EUREKA-LINKEDIN:BEGIN -->"
if [ ! -f "$UCM" ]; then
  if [ "$MODE" = "check" ]; then say "MISSING      user CLAUDE.md LinkedIn block"; rc=1
  else cp "$BLOCK" "$UCM" && say "INSTALLED    user CLAUDE.md LinkedIn block"; fi
elif grep -qF "$BEGIN" "$UCM"; then
  cur="$(sed -n '/<!-- EUREKA-LINKEDIN:BEGIN -->/,/<!-- EUREKA-LINKEDIN:END -->/p' "$UCM")"
  if [ "$cur" = "$(cat "$BLOCK")" ]; then say "OK           user CLAUDE.md LinkedIn block"
  elif [ "$MODE" = "check" ]; then say "OUTDATED     user CLAUDE.md LinkedIn block"; rc=1
  else
    backup "$UCM"
    { sed '/<!-- EUREKA-LINKEDIN:BEGIN -->/,$d' "$UCM"; cat "$BLOCK"; sed '1,/<!-- EUREKA-LINKEDIN:END -->/d' "$UCM"; } > "$UCM.tmp" \
      && mv "$UCM.tmp" "$UCM" && say "UPDATED      user CLAUDE.md LinkedIn block"
  fi
else
  warn "KEPT         $UCM exists without the LinkedIn block; not edited. To add it: cat $BLOCK >> $UCM"
fi

# 5. Python (li-human scripts, arabic_guard, privacy_check need only the standard library)
if command -v python3 >/dev/null 2>&1; then say "PYTHON       $(python3 --version 2>&1)"
else warn "python3 not found: li-human, arabic_guard and privacy_check will not run"; rc=1; fi

[ "$MODE" = "check" ] || say "Done. A NEW Claude Code session loads newly installed skills."
exit $rc
