# rules.md: shared rules for all LinkedIn drafts (SAMER, EUREKA, IVEIN)

Read after `voice.md`. These rules override any li-* skill instruction they conflict with.

## 1. Drafts only. Nothing leaves this conversation automatically.

- Every output is a draft marked `DRAFT - NOT APPROVED`. Samer approves, edits and posts or sends
  it himself.
- No posting, scheduling, commenting, messaging, connecting or liking on LinkedIn, by any route:
  no browser automation, no LinkedIn API, no third-party scheduler, no email or Gmail sending.
- No LinkedIn login, no scraping of profiles, feeds, inboxes or search results. Work only from text
  or screenshots Samer pastes.
- "yes" to a draft only means "log it as approved" (li-post writes `log.md`). It never means "post it".

## 2. Truth

- Never fabricate achievements, statistics, experiences, client results, testimonials, mutual
  connections, or things Samer has read. Unknown facts stay as `{{...}}` and are flagged.
- External statistics need a named, checkable source that Samer can verify before posting. If the
  source is not certain, leave `{{source}}` and flag it.

## 3. Confidentiality and healthcare compliance

- No patient-identifiable information, ever. No real health data in examples. Use clearly fictional
  examples ("Demo General Hospital").
- No confidential client, contract, financial or audit information.
- iVein (medical services) content: education only, no outcome guarantees, no before/after claims,
  no pricing promotions unless Samer confirms they comply with the medical advertising rules of the
  target country. Flag every iVein draft with `MEDICAL REVIEW NEEDED` before publishing.

## 4. Language

- **English drafts:** run li-human as the skill says (`humanize.py`, then `detect.py`).
- **Arabic or mostly-Arabic drafts:** do NOT run `humanize.py` or `detect.py`. They delete Arabic
  direction marks and replace punctuation, and their scores only measure English. Instead run:
  `python3 ~/.claude/linkedin/tools/arabic_guard.py draft.txt --report`
  and rewrite any stock phrases it flags. Report "AI-detection score: not applicable (Arabic)".
- Keep Arabic punctuation (، ؛ ؟ « ») and meaning exactly. Do not convert Arabic commas to Latin.
- Bilingual posts: write each language natively. The Arabic is not a translation of the English.
  Show them as two blocks, English first unless the target audience is Arabic-first.
- Arabic stock phrases to avoid: في عالمنا اليوم، في ظل التطورات المتسارعة، لا شك أن، مما لا شك فيه،
  تجدر الإشارة إلى، نقلة نوعية، حجر الزاوية، رحلة ملهمة، يسعدني أن أعلن، فخور جدا.

## 5. One humanizer per draft

For LinkedIn drafts, li-human (English) or arabic_guard (Arabic) is the humanizer. Do not also run
`humanizer:humanizer` on the same draft (the project's "one skill per job" rule).

## 6. Where files live

- Plan: `~/.claude/linkedin/plan.md`. Log: `~/.claude/linkedin/log.md`.
- In a Claude Code cloud session these files are lost when the session ends. At the end of a
  planning or audit session, show the plan/log in the reply so Samer can keep a copy, and remind him
  where it was saved.
