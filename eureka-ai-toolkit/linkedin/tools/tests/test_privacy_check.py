"""Tests for privacy_check.py. All sample data is fictional."""
import os
import subprocess
import sys
import tempfile
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
TOOLS = os.path.dirname(HERE)
REPO = os.path.abspath(os.path.join(TOOLS, "..", "..", ".."))
sys.path.insert(0, TOOLS)

import privacy_check as pc  # noqa: E402


def kinds(text):
    return sorted({f["kind"] for f in pc.scan_text(text)})


class ScanText(unittest.TestCase):
    def test_flags_email_address(self):
        self.assertEqual(kinds("contact: demo.person@example.org"), ["email"])

    def test_flags_egyptian_and_gulf_phone_numbers(self):
        self.assertEqual(kinds("call 01012345678"), ["phone"])
        self.assertEqual(kinds("call +966 50 123 4567"), ["phone"])

    def test_flags_personal_linkedin_profile_url(self):
        self.assertEqual(kinds("see linkedin.com/in/demo-person"), ["linkedin-profile"])

    def test_flags_patient_identifiers(self):
        self.assertEqual(kinds("Patient name: Demo Case, MRN 12345"), ["patient"])

    def test_flags_egyptian_national_id(self):
        self.assertEqual(kinds("ID 29001011234567"), ["national-id"])

    def test_flags_credentials(self):
        self.assertEqual(kinds("api_key = abc123"), ["credential"])

    def test_flags_explicit_confidential_marker(self):
        self.assertEqual(kinds("[CONFIDENTIAL] deal terms"), ["confidential-marker"])

    def test_clean_strategy_text_passes(self):
        self.assertEqual(kinds("Accreditation drives growth. 35% educational content. Q1 2027."), [])

    def test_dates_and_percentages_are_not_phones(self):
        self.assertEqual(kinds("2026-12-05, 16 posts, 1,140 characters, sha 245af62e73"), [])


class Cli(unittest.TestCase):
    def test_cli_fails_on_a_file_with_an_email(self):
        with tempfile.NamedTemporaryFile("w", suffix=".md", delete=False, encoding="utf-8") as fh:
            fh.write("reach demo@example.org\n")
        try:
            r = subprocess.run([sys.executable, "-I", os.path.join(TOOLS, "privacy_check.py"), fh.name],
                               capture_output=True, text=True)
            self.assertEqual(r.returncode, 1)
            self.assertIn("email", r.stdout)
        finally:
            os.unlink(fh.name)

    def test_committable_workspace_files_are_clean(self):
        r = subprocess.run([sys.executable, "-I", os.path.join(TOOLS, "privacy_check.py")],
                           capture_output=True, text=True, cwd=REPO)
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)

    def test_private_folder_is_git_ignored(self):
        r = subprocess.run(["git", "check-ignore", "-q", "linkedin-workspace/private/x.md"], cwd=REPO)
        self.assertEqual(r.returncode, 0)


if __name__ == "__main__":
    unittest.main()
