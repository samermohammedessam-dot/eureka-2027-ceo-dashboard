# Drafts library (public-safe drafts)

One file per draft: `YYYY-MM-DD_<BRAND>_<lang>_<slug>.md`, for example
`2026-12-07_SAMER_en_accreditation-operating-system.md`.

Each file starts with:
```
brand: SAMER | EUREKA | IVEIN
language: en | ar
category: E1-E5   theme: T1-T10
status: draft | approved | published | dropped
idea: I-xxx   approval: A-xxx (when approved)
placeholders: list of open {{...}} items
qc: the QC REVIEW block
```
Drafts that contain anything confidential (unannounced deals, client names without approval,
internal numbers) go to `~/.claude/linkedin/drafts-confidential/`, never here.
