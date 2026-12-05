# workflows.md: Samer's LinkedIn growth system

Every workflow reuses the 11 installed li-* skills (plus existing research skills where stated). No new
skills. Every workflow starts with voice.md → rules.md → brand file → voice profile, and ends with the
QC review and Samer's manual approval. **Nothing posts, sends, schedules, scrapes or logs into LinkedIn.**

Paths: `ws/` = `~/.claude/linkedin/workspace/` (git, public-safe), private = `~/.claude/linkedin/` (the private folder; git-ignored).

| # | Workflow | Cadence | Skills | Main outputs |
|---|---|---|---|---|
| W1 | Weekly content planning | weekly (Sun) | li-plan (+ li-audit findings) | `ws/content/calendar.md`, private `plan.md` |
| W2 | Executive thought leadership | 2-3/week | li-post (+ li-human or arabic_guard) | drafts in `ws/content/drafts/` |
| W3 | Bilingual content | 1/week | li-post ×2 | EN + AR drafts, each cleaned by its own tool |
| W4 | LinkedIn profile optimization | quarterly | li-profile | profile rewrite drafts |
| W5 | Content intelligence | monthly + when ideas run low | li-audit, li-plan, li-repurpose | `ws/content/ideas-bank.md` |
| W6 | Healthcare industry insights | 2/month | last30days or deep-research → li-post | sourced insight drafts |
| W7 | B2B lead generation | ongoing | li-reply, li-inbox, li-post (EUREKA) | reply drafts, `~/.claude/linkedin/bd-opportunities.md` |
| W8 | Strategic networking | 20 min/day | li-plan (engage list), li-comment | comment drafts, `~/.claude/linkedin/networking-targets.md` |
| W9 | Personalized executive outreach | as needed | li-dm | invite + messages, `~/.claude/linkedin/outreach-history.md` |
| W10 | Case study development | when an approved result exists | li-post / li-carousel (EUREKA, IVEIN, SAMER-E5) | case-study drafts tied to `ws/library/achievements-approved.md` |
| W11 | Educational carousels | ≤1/fortnight/brand | li-carousel | slide copy, then PDF on approval |
| W12 | Content repurposing | after any lecture/webinar/article | li-repurpose → li-post | a week of standalone drafts |
| W13 | Monthly performance review | first week of month | li-audit → li-plan | `ws/performance/reviews/YYYY-MM.md`, `tracking.md` row |

---

### W1 Weekly content planning
1. Read `ws/strategy/strategic-goals.md` (editorial mix), `ws/content/calendar.md`, `ws/content/ideas-bank.md`,
   `ws/content/published-history.md`, and last month's review.
2. `/li-plan` per identity (SAMER first; EUREKA/IVEIN only if active). Override li-plan's defaults: Cairo/Riyadh
   time zones, Sunday-Thursday, and the E1-E5 mix instead of its Proof/Opinion/Teach/Story/Offer split
   (mapping in strategic-goals.md). Max 4 personal posts.
3. Each slot: BRAND, category, theme, language, hook #, angle, idea ID. E2 slots only where an approved
   experience exists; E5 only from approved achievements.
4. Write slots to `ws/content/calendar.md`; the full output with the engagement list goes to private `plan.md`.

### W2 Executive thought leadership
1. Pick a calendar slot or idea. If the idea needs a fact not in the knowledge base, ask one batched question.
2. `/li-post` with BRAND: SAMER and the right voice profile. 3 hooks, 1 draft.
3. English → li-human; Arabic → arabic_guard (rules.md §4). Then the QC review.
4. Save to `ws/content/drafts/` (or private if confidential). On approval: a row in `ws/records/approvals.md`.

### W3 Bilingual content
1. Decide which language leads (Arabic-first for Egypt/Libya/KSA owner audiences, English for investors/GCC executives).
2. Draft each language natively with `/li-post` (personal-en / personal-ar profiles). Same idea, not a translation.
3. Clean each with its own tool. QC each. Save as two files with the same draft ID plus `_en` / `_ar`.

### W4 LinkedIn profile optimization
1. Samer pastes his current headline, about, experience and featured items (no login).
2. `/li-profile`: score against the rubric, then rewrite in fix-first order using only knowledge-base facts.
   Headline and about position him as an independent executive (themes T1-T10), not as an ad for either company.
3. Provide EN and, if wanted, AR versions. QC. Samer pastes them in himself.

### W5 Content intelligence
1. Inputs: the last monthly review, `published-history.md`, `ideas-bank.md`, and anything Samer pastes
   (questions he was asked, comments, client questions; anonymised).
2. `/li-audit` patterns → which themes/hooks/languages work. `/li-repurpose` on any long asset Samer has.
3. Add 8-12 new angles to `ideas-bank.md`, tagged with category/theme, flagging the facts each needs.
   Balance toward under-used categories in the mix.

### W6 Healthcare industry insights
1. Research a regional healthcare topic with the existing `last30days` or `anthropic-skills:deep-research`
   skill (public web sources, never LinkedIn scraping).
2. Keep only claims with a named, checkable source. List the sources under the draft.
3. `/li-post` (E3 or E1): Samer's practical interpretation is the post; the news is the context. Any opinion
   not confirmed by Samer is marked "to confirm". QC with a strict factual-accuracy check.

### W7 B2B lead generation
1. Samer pastes comments on his posts (`/li-reply`) or his inbox messages (`/li-inbox`).
2. LEAD bucket: answer in public fully and helpfully; one-line open door. No pitch on the SAMER profile.
3. Qualify (organization type and size, country, need, timeline) and record only in `~/.claude/linkedin/bd-opportunities.md`.
4. EUREKA page: one Offer/Proof post a fortnight at most, approved facts only.

### W8 Strategic networking
1. The engagement list from W1 (5 reach / 3 peers / 2 buyers, spread across Egypt, KSA, Libya, GCC); names in private.
2. Samer pastes posts he wants to engage with. `/li-comment` gives 2 options of different types, in the post's language.
3. Comments he uses are noted in `~/.claude/linkedin/outreach-history.md`, to avoid over-commenting on the same people.

### W9 Personalized executive outreach
1. Samer gives: who (role, organization), the real reason to reach out now, and what he wants.
   No real reason means no message, and the skill says so.
2. `/li-dm`: invite ≤200 characters with the count shown, first message, 2 follow-ups. Peer-to-peer, no pitch,
   no invented common ground. Arabic or English per the person.
3. Log the planned sequence in `~/.claude/linkedin/outreach-history.md`. Samer sends each one by hand. Max 20 invites a day.

### W10 Case study development
1. Only from an entry in `ws/library/achievements-approved.md` (e.g. an announced iVein accreditation) or a client
   result with recorded approval. No entry means no case study: return the approval request instead.
2. Structure: context (anonymised as needed) → challenge → approach → approved result → lesson.
3. EUREKA version (Eureka's approved role), IVEIN version (its own achievement), SAMER version (within the 10% E5
   share, framed as a lesson). Each brand separate; no confidential operational details.
4. `/li-post` or `/li-carousel`. QC. Approval record.

### W11 Educational carousels
1. `/li-carousel` only for sequence-shaped ideas (steps, frameworks). 8-12 slides.
2. Approve the slide copy first (QC). Build the PDF only after approval, using Eureka's brand style if the
   brand files define one (`{{brand colors/fonts}}`).

### W12 Content repurposing
1. Samer provides a transcript, lecture notes, article or webinar recording text (no patient or client data).
2. `/li-repurpose`: list extracts, then draft one post at a time through W2 (each one standalone).

### W13 Monthly performance review
1. Samer downloads the LinkedIn analytics export himself and shares the file or screenshots.
2. `/li-audit` per brand: engagement rate, comment ratio, reach multiple, top/bottom 5, patterns with stated
   confidence. Also measure the actual E1-E5 mix against the target.
3. Write `ws/performance/reviews/YYYY-MM.md` and a row in `ws/performance/tracking.md`.
4. Feed the findings to W1 and W5. Suggest mix adjustments; Samer decides.
