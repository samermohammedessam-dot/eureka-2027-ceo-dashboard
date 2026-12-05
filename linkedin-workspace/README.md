# LinkedIn workspace: Samer M. Essam · Eureka · iVein

The durable home of the LinkedIn growth system. Everything here is **public-safe** and lives in git.
Private records live in `private/`, which git ignores.

## Architecture

```
eureka-ai-toolkit/
  setup.sh ──(step 0, every new session)──► linkedin/install.sh
  vendor/linkedin-agent-skill/     pinned upstream skills (commit add2c23, SHA256-verified, unmodified)
  linkedin/install.sh              idempotent installer, never overwrites local files
  linkedin/tools/                  arabic_guard.py · privacy_check.py · tests/
  linkedin/user-claude-block.md    rules block for ~/.claude/CLAUDE.md

linkedin-workspace/   (git, public-safe)            ~/.claude/  (rebuilt every session)
  voice.md  ── brand router ◄──────────────────────── linkedin ──► linkedin-workspace/private/
  rules.md  ── drafts-only, truth, privacy, Arabic      ├─ voice.md, rules.md, workflows.md  (links)
  workflows.md ── W1-W13                                ├─ brands/ voice-profiles/ workspace/ tools/ (links)
  brands/   samer · eureka · ivein                      ├─ plan.md, log.md        (skills write here: private)
  voice/    personal-en · personal-ar · eureka · ivein  └─ networking-targets.md, outreach-history.md,
  strategy/ strategic-goals · audience-profiles             bd-opportunities.md, experiences-raw.md,
  knowledge/ executive-knowledge-base · experiences         achievements-pending.md, drafts-confidential/
  library/  achievements-approved                     skills/li-* (11, from vendor/)
  content/  ideas-bank · calendar · drafts/ · published-history
  records/  approvals
  performance/ tracking · reviews/
  quality/  review-checklist (10 checks)
  onboarding/ questionnaire
  private-templates/  empty schemas for the private tier
  private/            (git-ignored) ◄── ~/.claude/linkedin
```

How a skill sees it: every li-* skill reads `~/.claude/linkedin/voice.md`, which routes to
the brand file, the voice profile, `rules.md` and the workspace files. Writes to public-safe files
change this folder, which persists through git. Writes to `plan.md`, `log.md` and the private records
stay in `private/`.

## Public-safe vs private

| Public-safe (git) | Private (`private/`, never committed) |
|---|---|
| strategy, brands, voice profiles, verified facts, approved achievements and lessons, ideas, calendar slots, public-safe drafts, approval records, published history, aggregate performance | people's names and contacts, networking targets, outreach and comment history, BD opportunities and leads, raw experiences, unapproved achievements, confidential drafts, the skills' plan.md and log.md, raw analytics exports |

Before committing: `python3 eureka-ai-toolkit/linkedin/tools/privacy_check.py` (it also confirms
`private/` is ignored). It is a heuristic safety net, not a guarantee.

**Durability of private data:** in a cloud session `private/` disappears when the session ends.
On your own computer, set `EUREKA_LI_PRIVATE_DIR` to a private synced folder (for example, a folder in
Google Drive for desktop) and re-run the installer. In the cloud, ask Claude at the end of the session to
save a copy to your own private storage.

## User guide (short)

| You want to… | Say to Claude |
|---|---|
| Plan the week | `/li-plan` "plan my week, personal profile" |
| Write a post | `/li-post` "<idea>" (add: Arabic / English / both; Eureka or iVein if it is a company post) |
| A bilingual post | "write this as an English and an Arabic post: <idea>" |
| Comment on a post | `/li-comment` + paste the post |
| Reply to comments | `/li-reply` + paste the comments |
| Outreach message | `/li-dm` "<who, why now, what I want>" |
| Inbox triage | `/li-inbox` + paste the messages |
| Profile review | `/li-profile` + paste headline, about, experience |
| Carousel | `/li-carousel` "<framework or steps>" |
| Repurpose a lecture or article | `/li-repurpose` + paste the text |
| Monthly review | `/li-audit` + your LinkedIn analytics export |
| Industry insight | "W6 industry insight on <topic>" |
| Case study | "W10 case study for <approved achievement>" |
| Approve a draft | "approved" (recorded in `records/approvals.md`; you post it yourself) |
| Record that it is live | "posted today, link …" (recorded in `content/published-history.md`) |

Fill in `onboarding/questionnaire.md` (section A first) to replace placeholders with real facts.
