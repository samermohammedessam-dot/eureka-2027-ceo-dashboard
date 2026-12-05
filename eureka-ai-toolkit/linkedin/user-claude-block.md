<!-- EUREKA-LINKEDIN:BEGIN -->
## LinkedIn skills (li-*): Samer M. Essam / Eureka / iVein
Managed by eureka-ai-toolkit/linkedin/install.sh. Applies whenever any li-* skill is used.
- First read `~/.claude/linkedin/voice.md` (brand router) and `~/.claude/linkedin/rules.md`; print `BRAND:` and `DRAFT - NOT APPROVED` first.
- Arabic or mostly-Arabic text: never run li-human's `humanize.py` or `detect.py`; run `python3 ~/.claude/linkedin/tools/arabic_guard.py <file> --report`. No AI-detection score for Arabic.
- AI-detection scores are style heuristics, not evidence of authorship or quality. Run the QC review in `~/.claude/linkedin/workspace/quality/review-checklist.md`.
- Drafts only: never post, send, schedule, connect, scrape or log into LinkedIn, and never use email or other tools to send drafts.
- Never fabricate experiences, numbers, credentials, testimonials, achievements or opinions; use `{{placeholders}}`.
- Private records (people, outreach, BD, raw experiences) stay in `~/.claude/linkedin/` (private, git-ignored); public-safe files are under `~/.claude/linkedin/workspace/`.
- Write files only through the real paths in `~/.claude/linkedin/paths.md` (files under `~/.claude` are treated as sensitive), including li-plan's `plan.md` and the `log.md` file.
<!-- EUREKA-LINKEDIN:END -->
