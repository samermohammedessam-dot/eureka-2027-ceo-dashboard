# EUREKA AI Setup Report
**Eureka Healthcare Development Experts — Claude Professional AI Workspace**
Date: 2026-12-01 · Workspace: `eureka-2027-ceo-dashboard` (branch `claude/install-claude-plugins-tquwpa`)

> Testing used only fictional data ("Demo Clinic", example.com). No patient or client data was used.

---

## 1. Environment check (Phase 1)

| Item | Result |
|---|---|
| Environment | Claude Code on the web (claude.ai cloud session). Linux container: Ubuntu 24.04 |
| Claude Code | 2.1.333 ✅ |
| Git | 2.43.0 ✅ |
| Node.js / npm / npx | v22.23.5 / 10.9.9 / 10.9.9 ✅ |
| Python / uv / bun | 3.13.18 / 0.11.32 / 1.4.4 ✅ |
| FFmpeg / Chrome (for video) | 6.1.1 / available ✅ |
| Missing prerequisites | None. Nothing was installed at the system level. |
| Already present (synced from your claude.ai account) | 12 plugins (operations, HR, design, sales, engineering, legal, marketing, product-management, small-business, canva, zoom, pdf-viewer) + `anthropic-skills` (docx, pptx, xlsx, pdf, skill-creator, …) |

**Important: the cloud container is temporary.** A "user scope" install would disappear when the session ends. So everything was installed at **project scope**. The config lives in `.claude/settings.json` inside the repo, and it comes back in every new session as long as the file is in the repo.

---

## 2. Installation results (Phases 2–3)

| # | Tool | Method (official, from the README) | Status | Version | Repo |
|---|---|---|---|---|---|
| 1 | **Superpowers** | `marketplace add obra/superpowers-marketplace` → `install superpowers@superpowers-marketplace` | ✅ Installed + tested | 7.0.2 | obra/superpowers |
| 2 | **Matt Pocock Skills** | `marketplace add mattpocock/skills` → `install mattpocock-skills@mattpocock` | ✅ Installed + discoverable | 1.3.2 | mattpocock/skills |
| 3 | **Taste Skill** | `marketplace add Leonxlnx/taste-skill` → `install taste-skill@taste-skill` | ✅ Installed + tested | 2.5.1 | Leonxlnx/taste-skill |
| 4 | **Impeccable** | `marketplace add pbakaus/impeccable` → `install impeccable@impeccable` | ✅ Installed + tested | 4.12.1 | pbakaus/impeccable |
| 5 | **Anthropic Skills** (`example-skills`) | `marketplace add anthropics/skills` → `install example-skills@anthropic-agent-skills` | ✅ Installed + discoverable | commit e4bb5d9 | anthropics/skills |
| 5b | Anthropic `document-skills` (Word/PPT/Excel/PDF) | — | ⏭️ **Not installed, on purpose**: already active as `anthropic-skills:docx/pptx/xlsx/pdf` from your account. Installing it again would only duplicate them. | — | — |
| 6 | **Humanizer** | `marketplace add blader/humanizer` → `install humanizer@humanizer` | ✅ Installed + tested | 4.0.0 | blader/humanizer |
| 7 | **Last30Days** | `marketplace add mvanhorn/last30days-skill` → `install last30days@last30days-skill` | ✅ Installed + diagnose = ready | 4.8.1 | mvanhorn/last30days-skill |
| 8 | **Claude SEO** | `marketplace add AgriciDaniel/claude-seo` → `install claude-seo@agricidaniel-claude-seo` | ✅ Installed + tested | 2.7.1 | AgriciDaniel/claude-seo |
| 9 | **HyperFrames** | `marketplace add heygen-com/hyperframes` → `install hyperframes@hyperframes` | ✅ Installed + CLI tested | plugin 0.10.5 / CLI 0.10.4 | heygen-com/hyperframes |
| 10 | **Cloudflare Security Audit** | `npx skills add https://github.com/cloudflare/security-audit-skill --skill security-audit` (its only documented method) | ✅ Installed in `.claude/skills/security-audit` + 34/34 tests passed | commit c1c8a8c | cloudflare/security-audit-skill |
| 11 | **Claude Mem** (optional) | — | ⏸️ **Not installed. Waiting for your approval** (see section 5) | 17.1.2 available | thedotmack/claude-mem |

**Install notes**
- Matt Pocock's and Superpowers' READMEs recommend the `claude-plugins-official` marketplace. That marketplace isn't available in this environment, so I used each author's own marketplace instead (the second method their documentation lists).
- HyperFrames: Claude Code warned about Git LFS files, but these are only images and examples. I checked: **all skill files are complete**. The CLI runs through `npx hyperframes`.

---

## 3. Security review of hooks and scripts (done before installing)

| Tool | Background code (hooks) | What it does | Assessment |
|---|---|---|---|
| Superpowers | SessionStart | Loads its own instruction file into the conversation. No network calls. | Safe |
| Impeccable | SessionStart, PostToolUse (after every edit), Stop | Runs a design checker on modified files. Downloads its engine **once** from GitHub releases and verifies it with a checksum. | Safe. Note: one GitHub connection on first use. |
| Last30Days | Stop | Saves completed research reports to local files. Can be turned off with `LAST30DAYS_AUTO_CAPTURE=0`. | Safe |
| Claude SEO | PreToolUse | **Protective**: blocks reading the plugin's API keys, caps paid DataForSEO spend, keeps PostHog read-only. | Safe and useful |
| Others | None | Instruction-only skills | Safe |

No security protection was disabled and no permission check was bypassed.

---

## 4. Verification (Phase 4)

1. **Discoverability:** a fresh Claude session was started inside the project and **all 10 tools appeared** in its skill list ✅
2. **Functional tests (fictional data):**

| Tool | Test | Result |
|---|---|---|
| Impeccable | `impeccable detect` on a sample HTML page | Found 4 issues (low contrast 1.2:1, 9px text, overused Inter font, purple "AI-look" gradient) ✅ |
| Superpowers | Ran its SessionStart hook | Returned the "You have superpowers" context correctly ✅ |
| Cloudflare Security Audit | The skill's own validator tests | pass 34 / fail 0 ✅ |
| HyperFrames | `npx hyperframes --version` + `doctor` | 0.10.4. FFmpeg + Chrome ready. Transcription/AI voice/music are optional and not installed. ✅ |
| Last30Days | `--diagnose` | status: ready. Free sources: Reddit, Hacker News, GitHub, Polymarket ✅ |
| Humanizer | Rewrote a generic marketing sentence | Removed the AI-sounding phrasing ✅ |
| Taste Skill | Visual direction for a fictional dashboard | Worked, and noted it is mainly built for marketing websites ✅ |
| Claude SEO | `seo-schema` for "Demo Clinic" | Valid MedicalOrganization JSON-LD ✅ |
| Matt Pocock / example-skills | Discoverability | Appear in the skill list ✅ (instruction-only skills; they run when you use them) |

3. **Reload:** the new tools work in **new sessions**. The session that installed them doesn't load them until you open a new session in the same repo (or run `/reload-plugins` on the CLI).
4. **Future sessions:** the `.claude/settings.json` file tells Claude Code which marketplaces and plugins to load. If you're asked to "trust" this folder or install the project's plugins, approve it.

---

## 5. Claude Mem: waiting for your decision

| Item | Details |
|---|---|
| What it does | Runs a second "observer" agent that takes notes on everything in the session and gives you a summary next session. |
| Where data is stored | Locally in `~/.claude-mem` (SQLite + Chroma vector database). |
| Background processes | A local **worker** HTTP service on the machine. **9 hooks** watch every prompt and every tool call (read/edit/run). |
| Privacy | It records everything it sees, including file contents. Anonymous **telemetry is on by default** (turn off with `npx claude-mem telemetry disable`). Cloud sync to cmem.ai is opt-in. Screenshots are kept by default. Wrap anything sensitive in `<private>` tags. |
| Cost | The installer offers a "claude-mem observer" with a 30-day trial that asks for a payment card. Without it, memory uses your Anthropic plan. |
| **Fit for your current environment** | ❌ Weak: the cloud container is wiped after the session, so `~/.claude-mem` would be lost each time. Only makes sense on your own computer. |
| **Recommendation** | Don't install it now. If you want it later, install it on your own computer, with telemetry off and no client data in the sessions. |

---

## 6. Skill count after setup

| Source | Tool/skill count |
|---|---|
| New plugins (9) | ~140 skills |
| Cloudflare (project skill) | 1 |
| Previously present (synced) | ~250 skills |

See `EUREKA_AI_TOOLKIT_GUIDE.md` for which skill to use for what and how to avoid overlap.

---

## 7. Persistence and portability (Phase 6)

### 7.1 What a brand-new cloud container restored with project settings alone
A separate cloud session was started from this branch, in a new container with no shared disk.

| Tool | Restored automatically? | Evidence |
|---|---|---|
| Cloudflare Security Audit (committed in `.claude/skills/`) | ✅ Yes | Listed as a skill; validator tests 34 pass / 0 fail |
| HyperFrames CLI (`npx -y hyperframes@0.10.4`) + FFmpeg + Chrome | ✅ Yes | CLI printed 0.10.4; binaries present in the base image |
| The 9 marketplace plugins (via `.claude/settings.json`) | ❌ **No** | `~/.claude/plugins/marketplaces` did not exist; no plugin namespaces in the skill list |

**Conclusion:** project settings only *declare* plugins. A fresh cloud container does not install them. So the setup changed to:

### 7.2 New design: the pinned Eureka AI Toolkit
- `eureka-ai-toolkit/.claude-plugin/marketplace.json`: one marketplace and 10 plugins, each locked to the reviewed commit. Passes `claude plugin validate`.
- `eureka-ai-toolkit/setup.sh`: idempotent, user-scope installer. Never updates on its own.
- `eureka-ai-toolkit/cloud-environment-setup.sh`: the environment setup script for Claude Code on the web.
- `eureka-ai-toolkit/apply-to-project.sh`: adds the toolkit, Cloudflare (pinned and verified) and the CLAUDE.md section to any repo. Never overwrites anything.
- `eureka-ai-toolkit/build-skill-zips.sh`: builds skill ZIPs for claude.ai (chat / Desktop).
- The old, unpinned project-scope plugins and `.claude/settings.json` were removed to avoid duplicates. The same commits are now installed from the Eureka marketplace.
- `example-skills` now carries only the 5 skills that aren't already in your account (no more duplicates of skill-creator, canvas-design, etc.).
- `claude-seo` is installed as **`seo-suite@eureka-ai-toolkit`** (marketplace names starting with `claude-` are reserved), but its skills keep the upstream prefix: **`/claude-seo:seo-audit`** (verified in a fresh session).

### 7.3 Verification matrix
| Check | Result | Status |
|---|---|---|
| Install into a completely empty Claude profile (separate HOME) | 10/10 installed; each commit matches its pin | ✅ Verified |
| `setup.sh --check` on empty profile | Reports, changes nothing | ✅ Verified |
| `setup.sh` run twice | Second run skips everything | ✅ Verified |
| Simulated version drift | Reported "PIN MISMATCH", not updated | ✅ Verified |
| `setup.sh --repin` | Restores pinned commit | ✅ Verified |
| `cloud-environment-setup.sh` run from the checkout parent folder (as the cloud does) | 9 plugins installed in ~28 s | ✅ Verified (this container) |
| `apply-to-project.sh` on a repo with an existing CLAUDE.md | Appended; existing text kept; second run skipped all | ✅ Verified |
| Cloudflare copy from pinned commit | Byte-identical to the tested copy | ✅ Verified |
| Skill ZIPs | humanizer 36 KB, security-audit 108 KB, taste 29 MB | ✅ Built / ⏳ upload not tested |
| Fresh cloud container **with** the environment setup script (new container, 10:40:02) | All 9 plugins at their pins before Claude started; humanizer ran; security-audit 34/0; hyperframes 0.10.4 | ✅ Verified |
| Claude Desktop / local CLI on Windows or macOS | — | ⏳ Not tested |
| claude.ai organization "Sync from GitHub" | Requires Team/Enterprise admin and its own repo | ⏳ Not tested |
| Uploaded skills inside regular Claude chat | — | ⏳ Not tested |
