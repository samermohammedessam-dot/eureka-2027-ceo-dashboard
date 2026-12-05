# Onboarding questionnaire: missing information only

Already known (do not ask again): Samer's roles at Eureka and iVein, MBA, lecturer and trainer,
areas of expertise, target markets, objectives, positioning themes, editorial mix, writing-style rules,
and Eureka's service areas.

Answer in any order, in Arabic or English. Each answer says where it goes. **Private** answers stay out of git.
Priority: answer section A first. It unlocks real voice and real proof; everything else improves precision.

## A. Highest impact (voice and proof)
| # | Question | Why it matters | Goes to | Tier |
|---|---|---|---|---|
| A1 | Paste 3 of your own LinkedIn posts in English and 2-3 in Arabic that sound most like you. | Calibrates the voice profiles from evidence instead of a brief | `voice/personal-en.md`, `voice/personal-ar.md` | public-safe |
| A2 | 3-5 achievements you are happy to see in public, with exact wording and whether they are already public (e.g. an announced accreditation). | Without them, every proof post carries `{{your number}}` | `library/achievements-approved.md` | public-safe once approved |
| A3 | 3 real experiences or lessons (situation, what you did, what it cost or taught), and how much may be said publicly. | 25% of the mix (E2) depends on real experiences | `~/.claude/linkedin/experiences-raw.md`, then an approved summary in `knowledge/experiences-and-lessons.md` | private, then public-safe |
| A4 | Which of the draft positions 3-5 in `strategy/strategic-goals.md` do you hold? Add up to 3 of your own. | Opinion posts must be your opinions | `strategy/strategic-goals.md` | public-safe |

## B. Credentials and facts (accuracy)
| # | Question | Goes to |
|---|---|---|
| B1 | Years of experience in healthcare management; MBA institution and year (if you want them public). | `knowledge/executive-knowledge-base.md` |
| B2 | Other certifications or roles you want mentioned (only real ones). | same |
| B3 | Where you lecture or train (institutions or program types) and whether they may be named. | same |

## C. Eureka and iVein (brand files)
| # | Question | Goes to |
|---|---|---|
| C1 | Which accreditation programs Eureka works with, and which countries it actually serves. | `brands/eureka.md`, knowledge base |
| C2 | Eureka's CTA channel (website, booking page, email or "message us"). | `brands/eureka.md` |
| C3 | iVein's specialty and service list, locations, and the medical lead who reviews clinical posts. | `brands/ivein.md` |
| C4 | iVein's LinkedIn audience (referring physicians, partners, insurers, investors, candidates). | `brands/ivein.md` |
| C5 | How Eureka should describe its relationship with iVein when citing it as a case study. | `brands/eureka.md` |
| C6 | Are the Eureka and iVein company pages in scope now, or only your personal profile for the first 90 days? | `workflows.md` cadence |

## D. Operations (how the system runs)
| # | Question | Goes to | Tier |
|---|---|---|---|
| D1 | Realistic weekly capacity: 3 or 4 personal posts? Who else (if anyone) reviews drafts before you? | `brands/samer.md` | public-safe |
| D2 | Where should private records live durably: a synced private folder on your computer, your Google Drive, or another place? | `EUREKA_LI_PRIVATE_DIR` / rules.md §7 | public-safe |
| D3 | Current follower count and last 90 days' analytics export (download it yourself from LinkedIn). | baseline in `performance/tracking.md` | public-safe aggregates |
| D4 | 10-20 people or organizations you want to be visible to (names stay private). | `~/.claude/linkedin/networking-targets.md` | private |
| D5 | Topics you never post about. | `rules.md` §3 | public-safe |
