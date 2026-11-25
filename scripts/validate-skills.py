#!/usr/bin/env python3
"""Validate the repository's Agent Skill folder names and SKILL.md metadata."""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
SKILLS = ROOT / "skills"
NAME_RE = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
errors = []

if not SKILLS.is_dir():
    print("ERROR: skills/ directory is missing")
    sys.exit(1)

folders = sorted(p for p in SKILLS.iterdir() if p.is_dir())
if not folders:
    errors.append("No skill folders found")

for folder in folders:
    skill_file = folder / "SKILL.md"
    if not NAME_RE.fullmatch(folder.name):
        errors.append(f"{folder.name}: folder name must be lowercase kebab-case")
    if not skill_file.is_file():
        errors.append(f"{folder.name}: missing SKILL.md")
        continue
    content = skill_file.read_text(encoding="utf-8")
    if not content.startswith("---\n"):
        errors.append(f"{folder.name}: YAML frontmatter must start on line 1")
        continue
    parts = content.split("---", 2)
    if len(parts) < 3:
        errors.append(f"{folder.name}: malformed YAML frontmatter")
        continue
    frontmatter = parts[1]
    name_match = re.search(r"^name:\s*([^\s#]+)\s*$", frontmatter, re.M)
    desc_match = re.search(r"^description:\s*(.+)$", frontmatter, re.M)
    if not name_match:
        errors.append(f"{folder.name}: missing name field")
    elif name_match.group(1).strip("'\"") != folder.name:
        errors.append(f"{folder.name}: frontmatter name does not match folder name")
    if not desc_match or len(desc_match.group(1).strip()) < 20:
        errors.append(f"{folder.name}: description missing or too short")
    if len(content.strip()) < 250:
        errors.append(f"{folder.name}: SKILL.md looks unexpectedly short")

if errors:
    print("Skill validation failed:")
    for error in errors:
        print(f" - {error}")
    sys.exit(1)

print(f"Skill validation passed: {len(folders)} skills checked.")
for folder in folders:
    print(f" - {folder.name}")
