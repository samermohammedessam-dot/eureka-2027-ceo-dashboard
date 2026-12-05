# Eureka 2027 — CEO Execution Management System

Google Sheets + Google Apps Script web app (see README.md for full architecture).

- `src/` is the clasp source (`.clasp.json` → `rootDir: src`). `manual-deploy/` is the same app
  concatenated into 7 files for copy-paste deployment. A change to the app must be made in
  `src/` **and** mirrored in `manual-deploy/`, or the two copies drift apart.
- Only files under `src/` are deployed. Tooling (`eureka-ai-toolkit/`, `.claude/`, `*.md`) stays outside it.
- Never put real client, patient or financial data in code, tests or examples.

<!-- EUREKA-AI-TOOLKIT:BEGIN -->
## Eureka AI Toolkit: when to use which skill

The user is the CEO of Eureka Healthcare Development Experts (healthcare consulting,
accreditation, operations, training). They are not a software developer: explain
decisions in plain language, and reply in Egyptian Arabic unless asked otherwise.

### Non-negotiable rules
- Never use real patient records, confidential client data, or real health data in
  development, examples, tests, screenshots or prompts. Use clearly fictional data
  (e.g. "Demo General Hospital").
- Run `security-audit` before any production deployment or client hand-over.
- One skill per job. Do not run two skills that do the same thing (see "Avoid" below).
- Do not install, update or remove plugins unless the user asks; versions are pinned
  in `eureka-ai-toolkit/.claude-plugin/marketplace.json`.
- If a listed skill is missing, tell the user to run `bash eureka-ai-toolkit/setup.sh`
  and start a new session; do not improvise an install.

### Activate automatically by task
Skills shown as `/name` are user-typed commands (they cannot be auto-invoked): suggest them, don't call them.

| When the task is… | Use | Avoid (overlap) |
|---|---|---|
| A new app, feature, tool or product idea | `superpowers:brainstorming` → `superpowers:writing-plans` → `superpowers:executing-plans` | `mattpocock-skills:implement`, `wayfinder` |
| Requirements are vague or the user says "grill me" | `mattpocock-skills:grilling`; then suggest the user type `/mattpocock-skills:to-spec` and `/mattpocock-skills:to-tickets` | |
| Writing or changing code | `superpowers:test-driven-development` | `mattpocock-skills:tdd` |
| A bug, failing test or odd behavior | `superpowers:systematic-debugging` (hard/perf cases: `mattpocock-skills:diagnosing-bugs`) | `engineering:debug` |
| About to say "done", commit or open a PR | `superpowers:verification-before-completion` | |
| Reviewing a diff | built-in `/code-review` | running several review skills at once |
| Visual direction for a website or landing page | `taste-skill:design-taste-frontend` | `example-skills:frontend-design` |
| Polishing or auditing any UI, especially dashboards, mobile/RTL layouts | `impeccable:impeccable` (`/impeccable polish`, `audit`, `critique`) | `design:design-critique` at the same time |
| Testing a web app in a real browser | `example-skills:webapp-testing` | |
| Word / PowerPoint / Excel / PDF | `anthropic-skills:docx`, `pptx`, `xlsx`, `pdf` | |
| Co-writing a long document, proposal or spec | `example-skills:doc-coauthoring` | |
| Public-facing text (posts, emails, articles, proposals) | finish with `humanizer:humanizer` | |
| Market trends, "what are people saying" | `last30days:last30days`; deep multi-source research: `anthropic-skills:deep-research` | |
| SEO, schema, local SEO, AI-search visibility | `claude-seo:seo-audit`, `seo-page`, `seo-schema`, `seo-local`, `seo-geo` | `marketing:seo-audit` |
| Arabic healthcare content and SEO | `anthropic-skills:mena-health-seo` + `claude-seo:seo-content` | |
| Marketing or training video, animated slides | `hyperframes:hyperframes` (CLI pinned: `npx -y hyperframes@0.10.4`) | |
| Security review before release | `security-audit` (full audit); for a single diff: `/security-review` | |
| Training course design / quizzes | `pptx` / `docx`; suggest the user type `/mattpocock-skills:teach` or `/mattpocock-skills:to-questionnaire` | |

### Task recipes
- **Accreditation / hospital audit app:** grilling (user may add /to-spec) → brainstorming → writing-plans → TDD → taste-skill → impeccable → webapp-testing → security-audit → verification-before-completion.
- **Dashboard or report:** writing-plans → impeccable → webapp-testing; monthly deck: pptx.
- **Proposal / feasibility study:** last30days or deep-research → docx + xlsx → humanizer.
- **Website:** taste-skill → superpowers build → impeccable → claude-seo:seo-audit + seo-schema → security-audit.
- **Social content / video:** last30days → draft → humanizer → hyperframes.
<!-- EUREKA-AI-TOOLKIT:END -->

<!-- EUREKA-LINKEDIN:BEGIN -->
## LinkedIn growth system (Samer / Eureka / iVein)
- LinkedIn work uses the 11 `li-*` skills (`/li-plan`, `/li-post`, `/li-comment`, `/li-reply`, `/li-dm`, `/li-inbox`, `/li-profile`, `/li-carousel`, `/li-repurpose`, `/li-audit`, `li-human`). Workflows: `linkedin-workspace/workflows.md`.
- For LinkedIn drafts this replaces the "Public-facing text → `humanizer:humanizer`" row: English uses `li-human`, Arabic uses `~/.claude/linkedin/tools/arabic_guard.py`. Never both.
- Always read `~/.claude/linkedin/voice.md` (brand router) and `rules.md` first. Drafts only: never post, send, schedule, scrape or log into LinkedIn.
- Public-safe data lives in `linkedin-workspace/` (git). Private records (people, outreach, BD, raw experiences) live in `linkedin-workspace/private/` (git-ignored). Run `python3 eureka-ai-toolkit/linkedin/tools/privacy_check.py` before committing workspace changes.
- Setup is automatic through `eureka-ai-toolkit/setup.sh`. Manual: `bash eureka-ai-toolkit/linkedin/install.sh`.
<!-- EUREKA-LINKEDIN:END -->
