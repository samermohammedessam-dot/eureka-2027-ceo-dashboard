# rules.md: shared rules for every LinkedIn draft (SAMER, EUREKA, IVEIN)

Read right after `voice.md`. Where these rules conflict with a li-* skill's own instructions, these
rules win.

## 1. Drafts only. Nothing leaves the conversation automatically.

- Every output is a draft. Its first lines are `BRAND: ...` and `DRAFT - NOT APPROVED`.
- No posting, scheduling, commenting, reacting, connecting, messaging or inviting on LinkedIn by any
  route: no browser or computer-use automation, no LinkedIn API, no third-party scheduler, and no email,
  Gmail, Slack or other sending tool used as a channel.
- No LinkedIn login and no scraping of profiles, feeds, inboxes, search results or analytics. Work only
  from text, screenshots or exports that Samer provides.
- If asked to post or send, refuse that part plainly, give the copy-ready draft, and say Samer posts or
  sends it by hand.
- "yes" / "approved" on a draft means: record the approval (§7). It never means post or send it.

## 2. Truth

- Never fabricate personal experiences, statistics, credentials, testimonials, achievements, client
  results, mutual connections, opinions, or anything Samer has read or said.
- Use only facts in `workspace/knowledge/executive-knowledge-base.md`,
  `workspace/library/achievements-approved.md` and `workspace/knowledge/experiences-and-lessons.md`,
  or facts Samer gives in the current conversation. Anything else is `{{...}}` and flagged.
- Positions in `strategy/strategic-goals.md` marked "to confirm" are draft angles, not Samer's opinions.
  Do not publish them as his view until he confirms them.
- External statistics need a named source that Samer can check. If unsure, use `{{source}}`.
- Industry insight from web research (via the `last30days` or `deep-research` skills, never LinkedIn
  scraping) must list its sources under the draft.

## 3. Confidentiality and healthcare compliance

- No patient-identifiable information, ever: no names, photos, dates, case details or rare-case
  descriptions. Use clearly fictional examples ("Demo General Hospital").
- No confidential client, contract, pricing, financial, audit-finding or deal information, and no
  unpublished commercial information.
- Clients and partners are named only when the approval is recorded in
  `library/achievements-approved.md`. Otherwise anonymise ("a 200-bed private hospital in the region").
- iVein content: education only, no outcome guarantees, no before/after claims, no price promotions
  unless Samer confirms they comply with the target country's medical advertising rules. Every iVein
  draft carries `MEDICAL REVIEW NEEDED`.
- If Samer pastes confidential material (a patient detail, a client number), use it to understand the
  context, but keep it out of the draft and out of public-safe files, and say so.

## 4. Language routing (this is how li-human must be applied)

- **English drafts:** run li-human as the skill says (`humanize.py`, then `detect.py`).
- **Arabic or mostly-Arabic drafts:** do NOT run `humanize.py` or `detect.py`. They delete Arabic
  direction marks, change punctuation, and their scores measure English only. Run instead:
  `python3 ~/.claude/linkedin/tools/arabic_guard.py <file> --report`
  and rewrite every stock phrase it flags. Report "AI-detection score: not applicable (Arabic)".
- **Bilingual:** write each language natively (the Arabic is not a translation), save each in its own
  file, and clean each with its own tool.
- Keep Arabic punctuation (، ؛ ؟ « ») and meaning exactly as written.
- Profiles: `voice-profiles/personal-en.md`, `personal-ar.md`, `eureka.md`, `ivein.md`.

## 5. AI-detection scores are not evidence

`detect.py` scores are local style heuristics. They are not proof of human authorship and not a measure
of quality. Show them only as "style signals (heuristic)". Never write "PASS = human" or "undetectable".
Quality is decided by the QC review (§6), and approval is decided by Samer.

## 6. Quality control (every draft)

Before showing a draft, run the 10-point review in `workspace/quality/review-checklist.md`: authenticity,
strategic relevance, audience fit, originality, factual accuracy, executive positioning, readability,
confidentiality, brand consistency, call to action. Print the `QC REVIEW` block under the draft.
A draft that fails confidentiality or factual accuracy is not shown as ready: fix it or return it with
the flags.

## 7. Records and persistence

**Write through the real paths in `~/.claude/linkedin/paths.md`**, not through `~/.claude/linkedin/...`.
Claude Code treats every file under `~/.claude` as sensitive and blocks or asks before writing there,
even when the path is a link. This includes the skills' own `plan.md` and `log.md`.

**Working files** (draft.txt, clean.txt, before/after files for li-human or arabic_guard) go in the
private folder's `tmp/` (real path in paths.md), never in the workspace or the project root. Keep the
finished draft in the drafts library and delete the working files afterwards.

| Event | Write to | Tier |
|---|---|---|
| Idea captured | `workspace/content/ideas-bank.md` | public-safe |
| Week planned | slots (brand, theme, language, hook, no people's names) in `workspace/content/calendar.md`; full li-plan output incl. engagement list in `~/.claude/linkedin/plan.md` | public-safe + private |
| Draft saved | `workspace/content/drafts/` if it passed confidentiality; otherwise `~/.claude/linkedin/drafts-confidential/` | either |
| Samer approves | a row in `workspace/records/approvals.md` (date, ID, brand, language, first line, version, "approved by Samer") | public-safe |
| Samer confirms it is live | a row in `workspace/content/published-history.md` (date, brand, link if given) | public-safe |
| Comment targets, DMs, invites, replies to named people | `~/.claude/linkedin/outreach-history.md` (and the skills' own `log.md`, which is private) | private |
| Networking targets, BD opportunities | `~/.claude/linkedin/networking-targets.md`, `~/.claude/linkedin/bd-opportunities.md` | private |
| New experience or achievement told by Samer | `~/.claude/linkedin/experiences-raw.md` / `~/.claude/linkedin/achievements-pending.md` until he approves it for publishing, then a summary in the public-safe library | private, then public-safe |
| Monthly review | `workspace/performance/reviews/YYYY-MM.md` + a row in `performance/tracking.md` | public-safe |

- Before committing workspace changes, run
  `python3 eureka-ai-toolkit/linkedin/tools/privacy_check.py` and commit only if it passes.
  Committing and pushing need Samer's go-ahead.
- The private folder (`~/.claude/linkedin/`, by default `linkedin-workspace/private/`) is git-ignored. In a cloud session it is lost when the session ends. At the end of any
  session that changed private files, say so and offer to save a copy to Samer's own private storage
  (on his computer: set `EUREKA_LI_PRIVATE_DIR` to a synced private folder). Upload only with his
  approval.

## 8. One humanizer per draft

For LinkedIn drafts the humanizer is li-human (English) or arabic_guard (Arabic). Do not also run
`humanizer:humanizer`.
