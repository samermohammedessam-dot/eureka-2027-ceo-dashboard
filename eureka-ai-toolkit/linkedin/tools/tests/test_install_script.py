"""Sandboxed tests of install.sh and its setup.sh integration (never touch the real ~/.claude)."""
import os
import shutil
import subprocess
import tempfile
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))
INSTALL = os.path.join(REPO, "eureka-ai-toolkit", "linkedin", "install.sh")
SETUP = os.path.join(REPO, "eureka-ai-toolkit", "setup.sh")
WS = os.path.join(REPO, "linkedin-workspace")
NO_CLAUDE_PATH = "/usr/local/bin:/usr/bin:/bin"   # claude and node live in /opt/node22/bin


def read(p):
    with open(p, encoding="utf-8") as fh:
        return fh.read()


def write(p, text):
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w", encoding="utf-8") as fh:
        fh.write(text)


class Sandbox(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp()
        self.cfg = os.path.join(self.tmp, "claude")
        self.priv = os.path.join(self.tmp, "private")
        self.env = dict(os.environ, CLAUDE_CONFIG_DIR=self.cfg, EUREKA_LI_PRIVATE_DIR=self.priv,
                        EUREKA_LI_WORKSPACE=WS)

    def tearDown(self):
        shutil.rmtree(self.tmp)

    def run_install(self, *args, script=INSTALL, path=None):
        env = dict(self.env)
        if path:
            env["PATH"] = path
        return subprocess.run(["bash", script, *args], capture_output=True, text=True, env=env)

    @property
    def home(self):
        return os.path.join(self.cfg, "linkedin")


class FreshInstall(Sandbox):
    def test_fresh_install_links_workspace_and_seeds_private_files(self):
        r = self.run_install()
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)
        self.assertEqual(os.path.realpath(self.home), os.path.realpath(self.priv))
        self.assertEqual(os.path.realpath(os.path.join(self.home, "voice.md")), os.path.join(WS, "voice.md"))
        self.assertTrue(os.path.isfile(os.path.join(self.priv, "plan.md")))
        self.assertTrue(os.path.isfile(os.path.join(self.priv, "log.md")))
        self.assertEqual(len([d for d in os.listdir(os.path.join(self.cfg, "skills")) if d.startswith("li-")]), 11)
        self.assertIn("EUREKA-LINKEDIN:BEGIN", read(os.path.join(self.cfg, "CLAUDE.md")))

    def test_paths_md_lists_real_write_paths_outside_dot_claude(self):
        self.run_install()
        text = read(os.path.join(self.priv, "paths.md"))
        self.assertIn(os.path.realpath(WS) + "/", text)
        self.assertIn(os.path.realpath(self.priv) + "/plan.md", text)

    def test_hand_edited_paths_md_is_kept(self):
        write(os.path.join(self.priv, "paths.md"), "my own notes\n")
        r = self.run_install()
        self.assertEqual(read(os.path.join(self.priv, "paths.md")), "my own notes\n")
        self.assertIn("KEPT", r.stderr)

    def test_second_run_changes_nothing(self):
        self.run_install()
        r = self.run_install()
        self.assertEqual(r.returncode, 0, r.stderr)
        for word in ["INSTALLED", "LINKED", "BACKUP", "MOVED", "UPDATED", "WROTE"]:
            self.assertNotIn(word, r.stdout)

    def test_check_mode_reports_and_changes_nothing(self):
        r = self.run_install("--check")
        self.assertEqual(r.returncode, 1)
        self.assertIn("MISSING", r.stdout)
        self.assertFalse(os.path.exists(self.cfg))


class NoOverwrite(Sandbox):
    def test_existing_user_claude_md_without_block_is_untouched(self):
        write(os.path.join(self.cfg, "CLAUDE.md"), "my own rules\n")
        r = self.run_install()
        self.assertEqual(read(os.path.join(self.cfg, "CLAUDE.md")), "my own rules\n")
        self.assertIn("not edited", r.stderr)

    def test_existing_private_data_is_never_overwritten(self):
        write(os.path.join(self.priv, "plan.md"), "MY REAL PLAN\n")
        self.run_install()
        self.assertEqual(read(os.path.join(self.priv, "plan.md")), "MY REAL PLAN\n")

    def test_foreign_li_skill_is_kept(self):
        write(os.path.join(self.cfg, "skills", "li-post", "SKILL.md"), "someone else's skill\n")
        r = self.run_install()
        self.assertEqual(read(os.path.join(self.cfg, "skills", "li-post", "SKILL.md")), "someone else's skill\n")
        self.assertIn("KEPT", r.stderr)

    def test_customized_voice_md_in_old_folder_is_preserved_not_linked(self):
        write(os.path.join(self.home, "voice.md"), "MY EDITED VOICE\n")
        write(os.path.join(self.home, "log.md"), "my approvals log\n")
        r = self.run_install()
        self.assertEqual(read(os.path.join(self.home, "voice.md")), "MY EDITED VOICE\n")
        self.assertFalse(os.path.islink(os.path.join(self.priv, "voice.md")))
        self.assertEqual(read(os.path.join(self.priv, "log.md")), "my approvals log\n")
        self.assertIn("KEPT", r.stderr)
        backups = os.listdir(os.path.join(self.cfg, "backups"))
        self.assertEqual(len(backups), 1)


class Migration(Sandbox):
    def test_phase1_copy_is_backed_up_and_replaced_by_links(self):
        for rel in ["voice.md", "rules.md", "workflows.md", "brands/samer.md", "brands/eureka.md", "brands/ivein.md"]:
            old = subprocess.run(["git", "show", f"bb7356b:eureka-ai-toolkit/linkedin/config/{rel}"],
                                 capture_output=True, text=True, cwd=REPO, check=True).stdout
            write(os.path.join(self.home, rel), old)
        r = self.run_install()
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertTrue(os.path.islink(self.home))
        self.assertTrue(os.path.islink(os.path.join(self.priv, "voice.md")))
        self.assertNotIn("MOVED", r.stdout)
        self.assertIn("BACKUP", r.stdout)


class StartupIntegration(Sandbox):
    def test_setup_sh_installs_linkedin_even_without_claude_cli(self):
        r = self.run_install("--quiet", script=SETUP, path=NO_CLAUDE_PATH)
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)
        self.assertIn("Claude Code CLI not found", r.stderr)
        self.assertTrue(os.path.isfile(os.path.join(self.home, "voice.md")))
        self.assertTrue(os.path.isdir(os.path.join(self.cfg, "skills", "li-human")))

    def test_setup_sh_check_mode_passes_check_to_linkedin(self):
        r = self.run_install("--check", script=SETUP, path=NO_CLAUDE_PATH)
        self.assertIn("MISSING", r.stdout)
        self.assertFalse(os.path.exists(os.path.join(self.cfg, "linkedin")))


if __name__ == "__main__":
    unittest.main()
