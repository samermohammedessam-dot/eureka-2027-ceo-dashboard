#!/usr/bin/env python3
"""
privacy_check.py - block private data from being committed in linkedin-workspace/.

Scans every workspace file git would commit (tracked + untracked, not ignored), or the files given
on the command line, for: email addresses, phone numbers, personal LinkedIn profile URLs, patient
identifiers, Egyptian national IDs, credentials, and explicit [CONFIDENTIAL] markers.
It also checks that linkedin-workspace/private/ is git-ignored.

Exit 0 = clean, 1 = findings (do not commit), 2 = setup problem.
Heuristic: it catches common slips, it does not prove a file is safe. Human review still applies.

Usage
  python3 eureka-ai-toolkit/linkedin/tools/privacy_check.py            # the workspace, from the repo
  python3 eureka-ai-toolkit/linkedin/tools/privacy_check.py file.md    # specific files
"""

import os
import re
import subprocess
import sys

PATTERNS = [
    ("email", re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}")),
    ("phone", re.compile(r"(?<![\w.-])(?:\+\d{1,3}[\s-]?\d{1,4}(?:[\s-]?\d{2,4}){2,4}|0(?:1[0125]|9[1-5])\d{7,8})(?![\w-])")),
    ("linkedin-profile", re.compile(r"linkedin\.com/in/[\w%-]+", re.I)),
    ("patient", re.compile(r"\b(?:patient\s*(?:name|id)\s*[:=]|MRN\b|medical record (?:no|number)|date of birth\s*[:=]|DOB\s*[:=])", re.I)),
    ("national-id", re.compile(r"(?<!\d)[23]\d{13}(?!\d)")),
    ("credential", re.compile(r"\b(?:api[_-]?key|secret|password|passwd|token)\s*[:=]\s*\S+|\bsk-[A-Za-z0-9]{10,}|\bAKIA[0-9A-Z]{16}\b", re.I)),
    ("confidential-marker", re.compile(r"\[CONFIDENTIAL\]|^CONFIDENTIAL:", re.M)),
]
WORKSPACE = "linkedin-workspace"


def scan_text(text):
    findings = []
    for lineno, line in enumerate(text.splitlines(), 1):
        for kind, pattern in PATTERNS:
            for m in pattern.finditer(line):
                findings.append({"kind": kind, "line": lineno, "match": m.group(0)})
    return findings


def committable_workspace_files():
    out = subprocess.run(["git", "ls-files", "--cached", "--others", "--exclude-standard", WORKSPACE],
                         capture_output=True, text=True, check=True).stdout
    return [p for p in out.splitlines() if p and os.path.isfile(p)]


def private_is_ignored():
    return subprocess.run(["git", "check-ignore", "-q", f"{WORKSPACE}/private/probe.md"]).returncode == 0


def main():
    paths = sys.argv[1:]
    problems = 0
    if not paths:
        try:
            paths = committable_workspace_files()
        except (subprocess.CalledProcessError, FileNotFoundError):
            print("Run from inside the repository (git is needed).", file=sys.stderr)
            sys.exit(2)
        if not private_is_ignored():
            print(f"FAIL  {WORKSPACE}/private/ is NOT git-ignored")
            problems += 1
    for path in paths:
        try:
            with open(path, encoding="utf-8") as fh:
                text = fh.read()
        except (UnicodeDecodeError, OSError):
            continue
        for f in scan_text(text):
            problems += 1
            print(f"FAIL  {path}:{f['line']}  {f['kind']}  {f['match'][:40]}")
    if problems:
        print(f"\n{problems} finding(s). Move private data to the private folder before committing.")
        sys.exit(1)
    print(f"OK  {len(paths)} file(s) checked, nothing private found (heuristic check).")


if __name__ == "__main__":
    main()
