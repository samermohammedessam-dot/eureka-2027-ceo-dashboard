"""Validates the installed LinkedIn agent (11 skills + Eureka config). Fictional text only.

Run after install.sh:  python3 -m unittest discover -s eureka-ai-toolkit/linkedin/tools/tests -v
"""
import filecmp
import glob
import json
import os
import re
import subprocess
import sys
import tempfile
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
KIT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
VENDOR = os.path.join(KIT, "vendor", "linkedin-agent-skill")
CFG = os.environ.get("CLAUDE_CONFIG_DIR", os.path.expanduser("~/.claude"))
SKILLS = os.path.join(CFG, "skills")
LI = os.path.join(CFG, "linkedin")
NAMES = ["li-audit", "li-carousel", "li-comment", "li-dm", "li-human", "li-inbox",
         "li-plan", "li-post", "li-profile", "li-reply", "li-repurpose"]

SLOPPY_EN = (
    "In today’s fast-paced world, we must leverage robust solutions — it’s crucial.​ "
    "Moreover, Demo General Hospital will delve into a seamless journey. Let that sink in. "
    "It’s not just accreditation, it’s transformation. Thoughts?"
)


def read(path):
    with open(path, encoding="utf-8") as fh:
        return fh.read()


def write(path, text):
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(text)


def frontmatter(path):
    text = read(path)
    m = re.match(r"---\n(.*?)\n---\n", text, re.S)
    return m.group(1) if m else ""


def py(script, *args, stdin=None):
    return subprocess.run([sys.executable, "-I", script, *args], input=stdin,
                          capture_output=True, text=True, encoding="utf-8")


class Skills(unittest.TestCase):
    def test_all_eleven_installed_and_identical_to_pinned_copy(self):
        for n in NAMES:
            with self.subTest(skill=n):
                dest = os.path.join(SKILLS, n)
                self.assertTrue(os.path.isdir(dest))
                cmp = filecmp.dircmp(os.path.join(VENDOR, "skills", n), dest)
                self.assertEqual((cmp.left_only, cmp.right_only, cmp.diff_files), ([], [], []))

    def test_each_skill_has_valid_frontmatter(self):
        for n in NAMES:
            with self.subTest(skill=n):
                fm = frontmatter(os.path.join(SKILLS, n, "SKILL.md"))
                self.assertIn(f"name: {n}", fm)
                self.assertIn("description:", fm)

    def test_no_other_installed_skill_uses_an_li_name(self):
        others = glob.glob(os.path.join(CFG, "plugins", "cache", "**", "SKILL.md"), recursive=True)
        others += glob.glob(os.path.join(SKILLS, "synced", "**", "SKILL.md"), recursive=True)
        clashes = [p for p in others if re.search(r"^name:\s*li-", frontmatter(p), re.M)]
        self.assertEqual(clashes, [])


class SupportingFiles(unittest.TestCase):
    def test_hooks_json_has_21_formulas(self):
        d = json.loads(read(os.path.join(SKILLS, "li-post", "hooks.json")))
        self.assertEqual(len(d["hooks"]), 21)

    def test_profile_rubric_totals_100_over_12_items(self):
        d = json.loads(read(os.path.join(SKILLS, "li-profile", "rubric.json")))
        self.assertEqual(len(d["items"]), 12)
        pts = [i.get("points", i.get("max")) for i in d["items"]]
        self.assertEqual(sum(pts), 100)

    def test_slop_lexicon_loads(self):
        d = json.loads(read(os.path.join(SKILLS, "li-human", "slop.json")))
        self.assertGreaterEqual(len(d["words"]) + len(d["phrases"]), 100)
        self.assertEqual(len(d["structures"]), 11)


class HumanizerScripts(unittest.TestCase):
    H = os.path.join(SKILLS, "li-human", "humanize.py")
    D = os.path.join(SKILLS, "li-human", "detect.py")

    def test_humanize_strips_em_dash_invisible_chars_and_slop(self):
        r = py(self.H, "-", "--report", stdin=SLOPPY_EN)
        self.assertEqual(r.returncode, 0, r.stderr)
        for bad in ["—", "​", "’", "leverage", "delve", "seamless"]:
            self.assertNotIn(bad, r.stdout)
        self.assertIn("STRUCTURAL TELLS", r.stderr)

    def test_detect_scores_cleaned_text_higher(self):
        with tempfile.TemporaryDirectory() as t:
            a, b = os.path.join(t, "a.txt"), os.path.join(t, "b.txt")
            write(a, SLOPPY_EN)
            write(b, py(self.H, a).stdout)
            r = py(self.D, a, b, "--json")
            before, after = json.loads(r.stdout)
            self.assertGreater(after["human_score"], before["human_score"])

    def test_known_issue_humanize_deletes_arabic_direction_marks(self):
        # Documents WHY rules.md routes Arabic to arabic_guard.py instead.
        text = "المعيار ‎JCI‏ — نعم"
        out = py(self.H, "-", stdin=text).stdout
        self.assertNotIn("‏", out)
        self.assertNotIn("—", out)


class Config(unittest.TestCase):
    def test_linkedin_home_is_a_link_to_the_private_folder(self):
        self.assertTrue(os.path.islink(LI))
        self.assertTrue(os.path.realpath(LI).endswith(os.path.join("linkedin-workspace", "private")))

    def test_config_files_resolve_into_the_workspace(self):
        for f in ["voice.md", "rules.md", "workflows.md", "brands/samer.md", "brands/eureka.md",
                  "brands/ivein.md", "voice-profiles/personal-en.md", "voice-profiles/personal-ar.md",
                  "voice-profiles/eureka.md", "voice-profiles/ivein.md", "tools/arabic_guard.py",
                  "workspace/quality/review-checklist.md", "workspace/strategy/strategic-goals.md"]:
            with self.subTest(file=f):
                self.assertTrue(os.path.isfile(os.path.join(LI, f)))

    def test_skill_write_targets_are_private_regular_files(self):
        for f in ["plan.md", "log.md", "networking-targets.md", "outreach-history.md", "bd-opportunities.md"]:
            with self.subTest(file=f):
                path = os.path.join(LI, f)
                self.assertTrue(os.path.isfile(path) and not os.path.islink(path))

    def test_voice_routes_to_every_brand_and_voice_profile(self):
        voice = read(os.path.join(LI, "voice.md"))
        for b in ["samer", "eureka", "ivein"]:
            self.assertIn(f"~/.claude/linkedin/brands/{b}.md", voice)
        for v in ["personal-en", "personal-ar", "eureka", "ivein"]:
            self.assertIn(f"~/.claude/linkedin/voice-profiles/{v}.md", voice)
        for tag in ["BRAND: SAMER", "BRAND: EUREKA", "BRAND: IVEIN"]:
            self.assertIn(tag, voice)

    def test_every_path_mentioned_in_the_router_exists(self):
        voice = read(os.path.join(LI, "voice.md"))
        for rel in set(re.findall(r"`(?:~/.claude/linkedin/)?(workspace/[\w/.-]+\.md)`", voice)):
            with self.subTest(path=rel):
                self.assertTrue(os.path.isfile(os.path.join(LI, rel)))

    def test_rules_cover_drafts_truth_arabic_scores_and_qc(self):
        rules = read(os.path.join(LI, "rules.md"))
        for needle in ["DRAFT - NOT APPROVED", "Never fabricate", "arabic_guard.py",
                       "not proof of human authorship", "review-checklist.md", "privacy_check.py"]:
            self.assertIn(needle, rules)

    def test_eureka_may_cite_approved_public_ivein_achievements_only(self):
        eureka = " ".join(read(os.path.join(LI, "brands", "eureka.md")).split())
        self.assertIn("including **iVein Clinics**", eureka)
        self.assertIn("publicly announced and approved", eureka)
        self.assertIn("Never disclose a client's confidential operational information", eureka)
        self.assertNotIn("Never cite iVein as a Eureka client", eureka)

    def test_personal_brand_is_not_an_ad_channel_and_mix_sums_to_100(self):
        samer = read(os.path.join(LI, "brands", "samer.md"))
        self.assertIn("not an advertising channel", samer)
        goals = read(os.path.join(LI, "workspace", "strategy", "strategic-goals.md"))
        shares = [int(x) for x in re.findall(r"^\| E\d [^|]+\| (\d+)% \|", goals, re.M)]
        self.assertEqual(shares, [35, 25, 15, 15, 10])

    def test_qc_checklist_has_the_ten_checks(self):
        qc = read(os.path.join(LI, "workspace", "quality", "review-checklist.md"))
        for c in ["Authenticity", "Strategic relevance", "Audience fit", "Originality", "Factual accuracy",
                  "Executive positioning", "Readability", "Confidentiality", "Brand consistency", "Call to action"]:
            self.assertIn(c, qc)

    def test_every_workflow_names_a_real_skill_and_all_13_exist(self):
        wf = read(os.path.join(LI, "workflows.md"))
        for cmd in set(re.findall(r"/li-[a-z]+", wf)):
            self.assertIn(cmd[1:], NAMES)
        self.assertEqual(sorted(set(re.findall(r"^### (W\d+) ", wf, re.M)), key=lambda w: int(w[1:])),
                         [f"W{i}" for i in range(1, 14)])

    def test_router_and_rules_say_to_write_through_real_paths(self):
        self.assertIn("paths.md", read(os.path.join(LI, "voice.md")))
        self.assertIn("paths.md", read(os.path.join(LI, "rules.md")))
        self.assertTrue(os.path.isfile(os.path.join(LI, "paths.md")))

    def test_user_claude_md_carries_the_linkedin_block(self):
        self.assertIn("EUREKA-LINKEDIN:BEGIN", read(os.path.join(CFG, "CLAUDE.md")))


class Safety(unittest.TestCase):
    def test_scripts_make_no_network_or_process_calls(self):
        files = glob.glob(os.path.join(SKILLS, "li-*", "*.py")) + [os.path.join(LI, "tools", "arabic_guard.py")]
        self.assertEqual(len(files), 3)
        for f in files:
            src = read(f)
            for bad in ["import socket", "urllib", "requests", "http.client", "subprocess", "os.system", "eval(", "exec("]:
                with self.subTest(file=os.path.basename(f), token=bad):
                    self.assertNotIn(bad, src)


if __name__ == "__main__":
    unittest.main()
