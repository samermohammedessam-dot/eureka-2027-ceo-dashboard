#!/usr/bin/env bash
# Eureka AI Toolkit - safe, idempotent installer.
#
# Installs the version-pinned plugins listed in .claude-plugin/marketplace.json
# (next to this script) into Claude Code. Safe to run any number of times:
#   - a plugin already installed at its pinned commit is left alone;
#   - a plugin installed at a DIFFERENT commit is reported, never auto-updated
#     (re-run with --repin after you have reviewed the new pin);
#   - nothing is ever fetched from a branch head: every source is a fixed commit.
#
# Usage:
#   bash eureka-ai-toolkit/setup.sh            # install missing plugins (user scope)
#   bash eureka-ai-toolkit/setup.sh --check    # report only, change nothing
#   bash eureka-ai-toolkit/setup.sh --repin    # reinstall plugins whose commit != pin
#   bash eureka-ai-toolkit/setup.sh --quiet    # less output (used by the cloud setup script)
#
# It does NOT install system packages, Claude Mem, paid services, or API keys.
set -uo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFEST="$DIR/.claude-plugin/marketplace.json"
MARKET="eureka-ai-toolkit"
MODE="install"; QUIET=0
# Installed by default. security-audit is delivered per project instead
# (see apply-to-project.sh), so it is not duplicated at user level.
DEFAULT_PLUGINS="superpowers mattpocock-skills taste-skill impeccable example-skills humanizer last30days seo-suite hyperframes"
HYPERFRAMES_CLI="hyperframes@0.10.4"

for a in "$@"; do
  case "$a" in
    --check) MODE="check" ;;
    --repin) MODE="repin" ;;
    --quiet) QUIET=1 ;;
    -h|--help) sed -n 2,20p "$0"; exit 0 ;;
    *) echo "Unknown option: $a" >&2; exit 2 ;;
  esac
done

say()  { [ "$QUIET" = 1 ] || echo "$@"; }
warn() { echo "[eureka-ai-toolkit] $*" >&2; }

# 0. LinkedIn agent skills + workspace links (needs neither the Claude CLI nor Node, so it runs first;
#    all logic lives in linkedin/install.sh, which never overwrites local files)
LI_RC=0
if [ -f "$DIR/linkedin/install.sh" ]; then
  LI_FLAGS=""; [ "$QUIET" = 1 ] && LI_FLAGS="--quiet"; [ "$MODE" = "check" ] && LI_FLAGS="$LI_FLAGS --check"
  bash "$DIR/linkedin/install.sh" $LI_FLAGS || { warn "linkedin-agent reported issues (see above)"; LI_RC=1; }
fi

command -v claude >/dev/null 2>&1 || { warn "Claude Code CLI not found; nothing to do."; exit 0; }
command -v node   >/dev/null 2>&1 || { warn "Node.js not found; it is needed to read the manifest."; exit 1; }
[ -f "$MANIFEST" ] || { warn "Manifest missing: $MANIFEST"; exit 1; }

CFG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
INSTALLED="$CFG/plugins/installed_plugins.json"

pinned_sha() {  # pinned commit for plugin $1 from the manifest
  node -e '
    const m=require(process.argv[1]); const p=m.plugins.find(x=>x.name===process.argv[2]);
    process.stdout.write(p && p.source && p.source.sha ? p.source.sha : "");' "$MANIFEST" "$1"
}
installed_sha() {  # commit currently installed (user scope) for plugin $1, or ""
  [ -f "$INSTALLED" ] || { echo ""; return; }
  node -e '
    const fs=require("fs"); let d={}; try{d=JSON.parse(fs.readFileSync(process.argv[1]))}catch(e){}
    const e=((d.plugins||{})[process.argv[2]+"@'"$MARKET"'"]||[]).find(x=>x.scope==="user");
    process.stdout.write(e ? (e.gitCommitSha||"unknown") : "");' "$INSTALLED" "$1"
}

# 1. Marketplace (points at this folder; re-pointing is harmless and idempotent)
current_path="$(claude plugin marketplace list --json 2>/dev/null | node -e '
  let s="";process.stdin.on("data",c=>s+=c).on("end",()=>{try{const m=JSON.parse(s).find(x=>x.name==="'"$MARKET"'");process.stdout.write(m?(m.path||m.installLocation||""):"")}catch(e){}})')"
if [ "$current_path" != "$DIR" ]; then
  if [ "$MODE" = "check" ]; then say "MARKETPLACE  not registered at $DIR (would add)"
  else claude plugin marketplace add "$DIR" --scope user >/dev/null 2>&1 \
        && say "MARKETPLACE  registered: $DIR" || { warn "could not register marketplace"; exit 1; }
  fi
else
  say "MARKETPLACE  ok ($DIR)"
fi

# 2. Plugins
rc=0
for p in $DEFAULT_PLUGINS; do
  want="$(pinned_sha "$p")"; have="$(installed_sha "$p")"
  if [ -z "$want" ]; then warn "$p has no pinned sha in manifest; skipping"; rc=1; continue; fi
  if [ "$have" = "$want" ]; then say "OK           $p @ ${want:0:10}"; continue; fi
  if [ -n "$have" ] && [ "$MODE" != "repin" ]; then
    warn "PIN MISMATCH $p installed ${have:0:10}, pinned ${want:0:10} (review, then run --repin)"; rc=1; continue
  fi
  if [ "$MODE" = "check" ]; then say "MISSING      $p (would install @ ${want:0:10})"; rc=1; continue; fi
  [ -n "$have" ] && claude plugin uninstall "$p@$MARKET" --scope user >/dev/null 2>&1
  if claude plugin install "$p@$MARKET" --scope user >/dev/null 2>&1; then
    say "INSTALLED    $p @ ${want:0:10}"
  else
    warn "FAILED       $p (run: claude plugin install $p@$MARKET)"; rc=1
  fi
done

# 3. Duplicates from earlier, unpinned installs (reported, not removed)
if [ -f "$INSTALLED" ]; then
  node -e '
    const d=JSON.parse(require("fs").readFileSync(process.argv[1]));
    const want=new Set(process.argv[2].split(" ").concat(["claude-seo"]));
    for (const [id,es] of Object.entries(d.plugins||{})) {
      const [name,mk]=id.split("@"); if (mk==="'"$MARKET"'") continue;
      if (want.has(name)) for (const e of es) console.error("[eureka-ai-toolkit] DUPLICATE   "+id+" ("+e.scope+" scope) - remove with: claude plugin uninstall "+id+" --scope "+e.scope);
    }' "$INSTALLED" "$DEFAULT_PLUGINS" || true
fi

# 4. HyperFrames runtime (report only; nothing is installed system-wide)
for b in ffmpeg ffprobe; do command -v "$b" >/dev/null 2>&1 || warn "HyperFrames: $b not found (needed to render MP4)"; done
command -v google-chrome >/dev/null 2>&1 || command -v chromium >/dev/null 2>&1 || [ -x /opt/pw-browsers/chromium ] \
  || warn "HyperFrames: no Chrome/Chromium found (needed to render)"
say "HYPERFRAMES  CLI is pinned: run it as 'npx -y $HYPERFRAMES_CLI <command>'"

[ "$MODE" = "check" ] || say "Done. Start a NEW Claude Code session (or run /reload-plugins) to load the plugins."
[ "$LI_RC" = 0 ] || rc=1
exit $rc
