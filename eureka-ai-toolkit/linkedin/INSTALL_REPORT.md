# LinkedIn Agent Skill: installation report

Date: 2026-12-05 · Upstream: github.com/Jakeschincariol/linkedin-agent-skill @ `add2c23882fe79180737d242ff80a5da205eda6a` (MIT)
Status: **installed, configured and validated. Nothing was published, sent, scheduled or connected to LinkedIn.**

## 1. Pre-install audit

| Item | Finding |
|---|---|
| Existing user skills | `~/.claude/skills/session-start-hook`, `~/.claude/skills/synced/*` (claude.ai synced skills). No `li-*` names. |
| Existing plugins | 9 pinned `@eureka-ai-toolkit` plugins (superpowers, mattpocock-skills, taste-skill, impeccable, example-skills, humanizer, last30days, seo-suite, hyperframes) + Anthropic plugins. No name collisions (tested). |
| Project skills | `.claude/skills/security-audit` (unchanged). |
| Python | 3.13.18 at `/usr/local/bin/python3`. No packages needed. |
| Backups | `~/.claude/backups/pre-linkedin-20261205-073001/` (settings.json, installed_plugins.json, skills tree, CLAUDE.md, setup.sh and other toolkit docs) |

## 2. Security review of the upstream repository

- 21 files, ~95 KB. 11 `SKILL.md` instruction files, 3 JSON data files, 2 Python scripts, 1 voice template, plugin manifests.
- `humanize.py` and `detect.py`: standard library only (`argparse, json, os, re, statistics, sys, unicodedata`). No network, no subprocess, no eval/exec. They write files only with an explicit `-o`.
- No install scripts, no hooks, no MCP servers, no settings changes, no dependencies.
- Every skill is draft-only by design and forbids LinkedIn automation and scraping.
- **Finding:** `humanize.py` deletes Arabic direction marks (U+200E/U+200F/U+061C), zero-width joiners and all Unicode format characters, and turns the em dash into a Latin comma. `detect.py` counts Latin letters only. Both are unsuitable for Arabic. Mitigated by `arabic_guard.py` and the routing rule in `rules.md` (proven by a test).
- Integrity: the pinned copy is checked against `SHA256SUMS` before every install, and the installer refuses to run on a mismatch (tested by tampering).

## 3. Installed skills (user level, unprefixed commands)

| Skill | Path | Supporting files |
|---|---|---|
| li-post | `~/.claude/skills/li-post/` | `hooks.json` (21 formulas) |
| li-human | `~/.claude/skills/li-human/` | `humanize.py`, `detect.py`, `slop.json` (113 terms, 17 invisible classes, 11 structures) |
| li-profile | `~/.claude/skills/li-profile/` | `rubric.json` (12 items, 100 points) |
| li-plan, li-comment, li-reply, li-dm, li-inbox, li-audit, li-carousel, li-repurpose | `~/.claude/skills/<name>/` | `SKILL.md` |

The installed files are byte-identical to upstream. No customisation was written into the skills, so they can be upgraded cleanly.

## 4. Configuration (`~/.claude/linkedin/`)

| File | Purpose |
|---|---|
| `voice.md` | Samer's master voice profile **and the brand router**: every draft must start with `BRAND: SAMER / EUREKA / IVEIN` and load only that brand file |
| `rules.md` | Shared rules: drafts only (`DRAFT - NOT APPROVED`), no fabrication, confidentiality, medical review for iVein, Arabic handling, one humanizer per draft, cloud-file persistence |
| `workflows.md` | The 8 requested workflows mapped to skills |
| `brands/samer.md` | Executive personal brand: "I", MENA time zones and Sun-Thu work week, weekly mix, outreach limits |
| `brands/eureka.md` | Company page: "we", B2B lead qualification, education-first, never cites iVein as a client |
| `brands/ivein.md` | Clinic page: medical-advertising safeguards, `MEDICAL REVIEW NEEDED`, no Eureka selling |
| `tools/arabic_guard.py` | Arabic-safe cleaner: removes only ZWSP/BOM/soft hyphen/word joiner/tag characters, keeps direction marks and Arabic punctuation, flags Arabic stock phrases, gives **no** detection score for Arabic |
| `voice.template.md` | Upstream blank template, for reference |

Source of truth (persistent, in this repo): `eureka-ai-toolkit/vendor/linkedin-agent-skill/` (pinned copy + LICENSE + SHA256SUMS) and `eureka-ai-toolkit/linkedin/` (config, tools, tests, `install.sh`).

## 5. Dependencies

None beyond Python 3 (standard library). No pip, npm, sudo, browser or API keys.

## 6. Compatibility with existing skills

- No name collisions (automated test).
- Overlaps, and how they are resolved in `rules.md`: for LinkedIn drafts, `li-human` (English) or `arabic_guard` (Arabic) is the humanizer. Do not also run `humanizer:humanizer`. Prefer `li-*` over `marketing:draft-content`, `small-business:social-content-engine` and `sales:draft-outreach` for LinkedIn work.
- Existing settings, plugins, skills and project files were **not modified**. An attempted edit to add routing rows to `CLAUDE.md` and an auto-install step to `setup.sh` was blocked and abandoned, in line with the "do not modify project files" instruction (see unresolved issues).

## 7. Test results

`python3 -m unittest discover -s eureka-ai-toolkit/linkedin/tools/tests -v`: **25 passed, 0 failed** (warnings treated as errors).

| Group | Tests |
|---|---|
| Skills | all 11 installed and identical to pinned copy; valid frontmatter; no name clash |
| Supporting files | 21 hooks; rubric 12 items = 100 points; slop lexicon loads |
| Humanizer scripts | humanize strips em dash/invisible/slop on fictional English; detect scores the cleaned text higher; known issue: Arabic marks deleted |
| Arabic guard (10) | language detection; removes only unsafe chars; keeps RLM/LRM/ALM/ZWNJ/ZWJ, Arabic punctuation, dashes, quotes; flags clichés; CLI exit codes |
| Config | all files present; router names all three brands; rules forbid publishing; brand separation clauses; all 8 workflows reference real skills |
| Safety | no network/process calls in any of the 3 scripts |

Installer: `--check` reports missing; install is idempotent; an existing edited `voice.md` or a foreign `li-post` is **kept, not overwritten**; a tampered vendor file is refused.

Live run of `/li-post` (fictional accreditation idea): voice and brand loaded; draft 1,110 characters with a `{{number}}` placeholder instead of an invented figure. `detect.py`: 45.1 FLAGGED, weakest signal SPECIFICITY. That is the correct, honest outcome: the score rises only when Samer adds real numbers. `arabic_guard.py` on an Arabic sample: removed 1 zero-width space, kept direction marks, flagged "في عالمنا اليوم".

## 8. Unresolved issues and actions for Samer

1. **Cloud sessions are temporary.** `~/.claude` is wiped when this container ends. In each new session run: `bash eureka-ai-toolkit/linkedin/install.sh`. To automate it, approve adding one step to `eureka-ai-toolkit/setup.sh` (not done, because project files were not to be modified). On a personal computer, one run is permanent.
2. **`plan.md` and `log.md` are lost with the container** in cloud sessions. Keep the copy shown in the chat, or run the skills on a personal computer.
3. **CLAUDE.md routing rows** for the li-* skills were not added (same reason as 1). `rules.md` covers it when the skills run.
4. **Placeholders to fill** in `voice.md` and the brand files: three real posts, words you use, positions 2-4, proof points, Eureka's official services/programs/countries/CTA, and all of iVein's facts. Until then the drafts carry `{{...}}` and the specificity score stays low.
5. **Argument substitution quirk:** when a li-* skill is called with arguments, Claude Code replaces `$1`, `$4` and `$12` in the skill text (e.g. "$4,200" in li-post's examples). This only affects the examples inside the skill, not your content. Upstream issue, left unmodified.
6. **Direct `/li-human` on Arabic text** does not read `rules.md` by itself. Ask for Arabic cleaning with `arabic_guard.py`, or use `/li-post`, which reads the rules.
7. **iVein medical advertising rules** per country (Egypt, KSA, Libya, GCC) were not researched. Every iVein draft is flagged for medical/compliance review.
