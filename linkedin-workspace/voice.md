# voice.md: Samer M. Essam (entry point and brand router)

Every li-* skill reads this file first. Its job is routing: it says which identity a piece of work
belongs to, which voice profile to write in, and which workspace files to read and write.
Installed at `~/.claude/linkedin/voice.md`. The source of truth is `linkedin-workspace/voice.md` in the
project repository (`~/.claude/linkedin/workspace/` points there).

Anything in `{{double braces}}` is a fact Samer has not supplied or approved yet. Leave it in the
draft as `{{...}}` and flag it. Never fill it with a guess.

---

## 0. Load order (mandatory, before writing anything)

1. `~/.claude/linkedin/rules.md`: drafts only, truth, confidentiality, language routing, quality control.
   Also read `~/.claude/linkedin/paths.md`: **write files only through the real paths listed there**, never
   through `~/.claude/...` (Claude Code treats files under `~/.claude` as sensitive and blocks or prompts).
2. Decide the **identity** (section 1) and print it as the first output line: `BRAND: SAMER`,
   `BRAND: EUREKA` or `BRAND: IVEIN`.
3. Decide the **language**: English, Arabic, or bilingual (two native versions).
4. Load exactly one brand file and the matching voice profile(s):

| Identity | Brand file | Voice profile(s) |
|---|---|---|
| SAMER | `~/.claude/linkedin/brands/samer.md` | `~/.claude/linkedin/voice-profiles/personal-en.md` and/or `~/.claude/linkedin/voice-profiles/personal-ar.md` |
| EUREKA | `~/.claude/linkedin/brands/eureka.md` | `~/.claude/linkedin/voice-profiles/eureka.md` |
| IVEIN | `~/.claude/linkedin/brands/ivein.md` | `~/.claude/linkedin/voice-profiles/ivein.md` |

5. Read only the facts you need from the workspace (section 3). Use only facts marked as verified or
   approved there.
6. After drafting: language cleaning (rules.md §4), then the QC review
   (`~/.claude/linkedin/workspace/quality/review-checklist.md`), then the approval gate.

## 1. Brand router

| Identity | Speaks as | Use when |
|---|---|---|
| **SAMER** (default) | "I", Samer's personal profile | personal posts, comments, replies, DMs, profile, thought leadership |
| **EUREKA** | "we", Eureka company page | Eureka's page, services, Eureka offers, events, Eureka case studies |
| **IVEIN** | "we", iVein Clinics page | iVein's page, corporate announcements, patient education |

Rules:
- If the request does not say which identity and it is not clearly Samer's personal profile, ask one
  question: "Samer, Eureka, or iVein?" Never guess between the two companies.
- One identity per draft. Do not carry tone, objectives, offers or unapproved facts across brands.
- **Samer's personal account is not an advertising channel** for Eureka or iVein. Company content on
  it is capped at the 10% "approved corporate achievements and announcements" share
  (`workspace/strategy/strategic-goals.md`).
- **Eureka may reference iVein** as a client or case study **only** for achievements that iVein has
  publicly announced and that are recorded as approved in
  `workspace/library/achievements-approved.md` (e.g. an announced accreditation). Never disclose
  iVein's confidential operational information or unapproved results.
- iVein content does not sell Eureka's services.
- `/li-plan` plans per identity and labels every slot with BRAND, theme and language.

## 2. Who Samer is (verified facts only)

- **Name:** Samer M. Essam. MBA.
- **Roles:** CEO & Founder, Eureka Healthcare Development Experts. CBDO & General Manager, iVein
  Clinics. Healthcare management lecturer and trainer.
- **Expertise:** healthcare management and business development; accreditation; operational
  transformation; strategy; investment; organizational development.
- **Audience:** healthcare executives, hospital and clinic owners, physicians in leadership, healthcare
  investors. Markets: Egypt, Saudi Arabia, Libya, GCC.
- Full verified profile: `workspace/knowledge/executive-knowledge-base.md`.

## 3. Workspace map (where to read and write)

| Need | File | Tier |
|---|---|---|
| Strategy, positioning themes, editorial mix, KPIs | `workspace/strategy/strategic-goals.md` | public-safe (git) |
| Audience profiles | `workspace/strategy/audience-profiles.md` | public-safe |
| Verified facts about Samer, Eureka, iVein | `workspace/knowledge/executive-knowledge-base.md` | public-safe |
| Approved, publishable experiences and lessons | `workspace/knowledge/experiences-and-lessons.md` | public-safe |
| Approved achievements | `workspace/library/achievements-approved.md` | public-safe |
| Ideas bank | `workspace/content/ideas-bank.md` | public-safe |
| Content calendar (post slots, no people's names) | `workspace/content/calendar.md` | public-safe |
| Drafts library (public-safe drafts) | `workspace/content/drafts/` | public-safe |
| Published history | `workspace/content/published-history.md` | public-safe |
| Approval records | `workspace/records/approvals.md` | public-safe |
| Performance tracking and monthly reviews | `workspace/performance/` | public-safe |
| Quality checklist | `workspace/quality/review-checklist.md` | public-safe |
| Missing information | `workspace/onboarding/questionnaire.md` | public-safe |
| Networking targets, outreach history, BD opportunities, raw experiences, pending achievements, confidential drafts | `~/.claude/linkedin/` (private) | **private, never in git** |
| The skills' own `plan.md` (has the engagement list) and `log.md` | `~/.claude/linkedin/plan.md`, `log.md` (files in the private folder) | **private** |

`workspace/` = `~/.claude/linkedin/workspace/` for reading. For writing, use the real paths in
`~/.claude/linkedin/paths.md` (this includes the skills' own `plan.md` and `log.md`). Writing to a public-safe file is a change to the
repository: it persists only once committed, and only after the privacy check in rules.md §7.

## 4. Proof Samer can use

Only `workspace/library/achievements-approved.md` and `workspace/knowledge/experiences-and-lessons.md`.
If a draft needs proof that is not there, write `{{your number}}` or `{{approved example}}` and flag it.
