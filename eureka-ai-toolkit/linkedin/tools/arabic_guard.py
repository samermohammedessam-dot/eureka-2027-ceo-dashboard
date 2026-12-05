#!/usr/bin/env python3
"""
arabic_guard.py - the Arabic-safe replacement for li-human's two scripts.

Why it exists: li-human's humanize.py deletes the right-to-left / left-to-right
marks (U+200E, U+200F, U+061C), the zero-width joiners, and every other Unicode
format character, and it turns the em dash into a Latin comma. On Arabic or mixed
Arabic/English text that breaks direction and punctuation. detect.py only counts
Latin letters, so its "human score" means nothing for Arabic.

What this does on Arabic or mostly-Arabic text:
  1. removes only characters that are never meaningful in Arabic prose:
     zero-width space, BOM, soft hyphen, word joiner, Unicode tag characters;
  2. keeps direction marks, joiners, Arabic punctuation (، ؛ ؟ « »), dashes
     and quotes exactly as written;
  3. FLAGS stock Arabic phrases for a human rewrite. It never replaces them.
It gives no detection score: English AI-detection scores do not apply to Arabic.

Standard library only. No network. Reads a file or stdin, writes stdout.

Usage
  python3 arabic_guard.py draft.txt --report
  python3 arabic_guard.py - --report < draft.txt
  python3 arabic_guard.py draft.txt -o clean.txt --report
Exit codes: 0 Arabic text handled, 3 text is not mainly Arabic (use li-human).
"""

import argparse
import re
import sys

ARABIC_LETTER = re.compile(r"[؀-ۿݐ-ݿࢠ-ࣿﭐ-﷿ﹰ-﻿]")
ANY_LETTER = re.compile(r"[^\W\d_]", re.UNICODE)

# Characters with no legitimate use inside Arabic prose. Everything else stays.
REMOVE = [
    ("U+200B ZERO WIDTH SPACE", re.compile("​")),
    ("U+FEFF BOM / ZERO WIDTH NO-BREAK SPACE", re.compile("﻿")),
    ("U+00AD SOFT HYPHEN", re.compile("­")),
    ("U+2060 WORD JOINER", re.compile("⁠")),
    ("U+E0000-E007F TAG CHARACTERS", re.compile("[\U000E0000-\U000E007F]")),
]

# Stock phrases that make Arabic LinkedIn posts read as generic. Flag only.
CLICHES = [
    "في عالمنا اليوم",
    "في ظل التطورات المتسارعة",
    "في عصر التحول الرقمي",
    "لا شك أن",
    "مما لا شك فيه",
    "تجدر الإشارة إلى",
    "غني عن القول",
    "في الختام",
    "رحلة ملهمة",
    "شغوف",
    "يسعدني أن أعلن",
    "فخور جدا",
    "نقلة نوعية",
    "حجر الزاوية",
    "على قدم وساق",
    "أكثر من أي وقت مضى",
]


def arabic_ratio(text):
    letters = ANY_LETTER.findall(text)
    if not letters:
        return 0.0
    return sum(1 for c in letters if ARABIC_LETTER.match(c)) / len(letters)


def is_arabic(text, threshold=0.5):
    return arabic_ratio(text) >= threshold


def safe_clean(text):
    hits = []
    for name, pattern in REMOVE:
        n = len(pattern.findall(text))
        if n:
            hits.append({"name": name, "count": n})
            text = pattern.sub("", text)
    return text, hits


def flag_cliches(text):
    return [c for c in CLICHES if c in text]


def main():
    ap = argparse.ArgumentParser(description="Arabic-safe cleaner for LinkedIn drafts.")
    ap.add_argument("input", nargs="?", default="-", help="file, or - for stdin")
    ap.add_argument("-o", "--out", help="write cleaned text here instead of stdout")
    ap.add_argument("--report", action="store_true", help="print what changed, to stderr")
    args = ap.parse_args()

    if args.input == "-":
        sys.stdin.reconfigure(encoding="utf-8")
        raw = sys.stdin.read()
    else:
        with open(args.input, encoding="utf-8") as fh:
            raw = fh.read()
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")

    if not is_arabic(raw):
        print(f"Text is {arabic_ratio(raw):.0%} Arabic letters: not mainly Arabic. "
              "Use the li-human scripts (humanize.py / detect.py) for English text.", file=sys.stderr)
        sys.exit(3)

    clean, hits = safe_clean(raw)
    if args.out:
        with open(args.out, "w", encoding="utf-8") as fh:
            fh.write(clean)
    else:
        sys.stdout.write(clean)

    if args.report:
        err = sys.stderr
        print("\nARABIC GUARD REPORT\n-------------------", file=err)
        print(f"Arabic letters: {arabic_ratio(raw):.0%}", file=err)
        if hits:
            for h in hits:
                print(f"  removed {h['count']:>3}x  {h['name']}", file=err)
        else:
            print("  nothing removed", file=err)
        print("  kept: direction marks, joiners, Arabic punctuation, dashes, quotes", file=err)
        found = flag_cliches(raw)
        if found:
            print("STOCK PHRASES (rewrite these yourself, not auto-fixed):", file=err)
            for c in found:
                print(f"  - {c}", file=err)
        print("AI-DETECTION SCORE: NOT APPLICABLE to Arabic. Judge by reading it aloud.", file=err)


if __name__ == "__main__":
    main()
