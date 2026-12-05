"""Tests for arabic_guard.py. All sample text is fictional."""
import os
import subprocess
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
TOOLS = os.path.dirname(HERE)
sys.path.insert(0, TOOLS)

import arabic_guard as ag  # noqa: E402

RLM, LRM, ALM, ZWNJ, ZWJ = "‏", "‎", "؜", "‌", "‍"
ZWSP, BOM, SHY, WJ = "​", "﻿", "­", "⁠"
TAG_A = chr(0xE0041)

AR = "الاعتماد ليس شهادة على الحائط، بل نظام تشغيل يومي للمستشفى؛ أليس كذلك؟"


class Language(unittest.TestCase):
    def test_arabic_text_is_detected_as_arabic(self):
        self.assertTrue(ag.is_arabic(AR))

    def test_english_text_is_not_arabic(self):
        self.assertFalse(ag.is_arabic("Accreditation is an operating system, not a plaque."))

    def test_mixed_text_with_mostly_arabic_is_arabic(self):
        self.assertTrue(ag.is_arabic(AR + " JCI CBAHI GAHAR"))


class SafeClean(unittest.TestCase):
    def test_removes_zero_width_space_bom_soft_hyphen_word_joiner_and_tags(self):
        dirty = f"{BOM}مرحبا{ZWSP} بكم{SHY} في{WJ} Eureka{TAG_A}"
        clean, hits = ag.safe_clean(dirty)
        self.assertEqual(clean, "مرحبا بكم في Eureka")
        self.assertEqual(sum(h["count"] for h in hits), 5)

    def test_keeps_direction_marks_and_joiners(self):
        text = f"المعيار {LRM}JCI{RLM} و{ALM}النسخة{ZWNJ}الثامنة{ZWJ}"
        clean, hits = ag.safe_clean(text)
        self.assertEqual(clean, text)
        self.assertEqual(hits, [])

    def test_keeps_arabic_punctuation_dashes_and_quotes(self):
        text = "قال المدير — بثقة — «الجودة قرار»، ثم سأل: لماذا؟ وأضاف؛ “نعم”"
        clean, _ = ag.safe_clean(text)
        self.assertEqual(clean, text)


class Cliches(unittest.TestCase):
    def test_flags_stock_arabic_phrases_without_changing_text(self):
        text = "في عالمنا اليوم، لا شك أن الجودة مهمة."
        found = ag.flag_cliches(text)
        self.assertIn("في عالمنا اليوم", found)
        self.assertIn("لا شك أن", found)

    def test_clean_text_has_no_flags(self):
        self.assertEqual(ag.flag_cliches(AR), [])


class Cli(unittest.TestCase):
    def run_cli(self, text, *args):
        return subprocess.run([sys.executable, "-I", os.path.join(TOOLS, "arabic_guard.py"), "-", *args],
                              input=text, capture_output=True, text=True, encoding="utf-8")

    def test_cli_outputs_cleaned_text_and_says_english_scores_do_not_apply(self):
        r = self.run_cli(f"{ZWSP}{AR}", "--report")
        self.assertEqual(r.returncode, 0)
        self.assertEqual(r.stdout.strip(), AR)
        self.assertIn("NOT APPLICABLE", r.stderr)

    def test_cli_on_english_text_points_to_li_human(self):
        r = self.run_cli("Accreditation is an operating system, not a plaque.", "--report")
        self.assertEqual(r.returncode, 3)
        self.assertIn("li-human", r.stderr)


if __name__ == "__main__":
    unittest.main()
