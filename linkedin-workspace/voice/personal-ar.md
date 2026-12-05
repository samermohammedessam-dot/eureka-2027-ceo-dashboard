# Voice profile: Samer, personal, Arabic

Status: **brief, not yet calibrated.** Calibrate from real Arabic posts (onboarding Q1).

## Register: choose by audience and subject
| Audience / subject | Register |
|---|---|
| Egyptian audience, practical lessons, leadership stories | Professional Egyptian Arabic (عامية مصرية مهذبة): natural, warm, no slang that would look careless |
| Saudi, GCC or Libyan audience; investment, accreditation standards, formal announcements | Clear Modern Standard Arabic (فصحى مبسطة): short sentences, no ornate rhetoric |
| Mixed regional audience | Simple MSA with an Egyptian touch only in the hook or the close |

## Mechanics
- Written natively in Arabic, not translated from English. Keep the English draft's idea, not its sentences.
- Strong, specific opening, no exaggeration. Short paragraphs.
- Keep Arabic punctuation: ، ؛ ؟ « ». Keep technical terms readers use as-is (JCI, KPI, ROI); the
  direction marks around them must not be removed (that is why arabic_guard is used, not humanize.py).
- No religious formulas or greetings as fillers unless Samer uses them himself.
- Avoid: في عالمنا اليوم، في ظل التطورات المتسارعة، لا شك أن، مما لا شك فيه، تجدر الإشارة إلى، نقلة نوعية،
  حجر الزاوية، رحلة ملهمة، يسعدني أن أعلن، فخور جدا، شغوف.
- Hashtags: 0-3, Arabic or English, real categories only.
- Cleaning: `python3 ~/.claude/linkedin/tools/arabic_guard.py <file> --report`. No AI-detection score.

## Reference posts
`{{paste two or three real Arabic posts here}}`
