#!/usr/bin/env python3
"""Checks that every skill has a name and description, and that every skill and file it points to exists."""
import re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
skills = {p.parent.name for p in ROOT.glob("skills/*/SKILL.md")}
errors = []
for path in sorted([*ROOT.glob("skills/**/*.md"), *ROOT.glob("docs/**/*.md"),
                    *ROOT.glob("proof-languages/*.md"), ROOT / "README.md"]):
    text, where = path.read_text(), path.relative_to(ROOT)
    if path.name == "SKILL.md":
        head = re.match(r"---\n(.*?)\n---\n", text, re.S)
        name = head and re.search(r"^name: (.+)$", head[1], re.M)
        if not name or name[1] != path.parent.name:
            errors.append(f"{where}: name is not {path.parent.name}")
        if not head or not re.search(r"^description: .", head[1], re.M):
            errors.append(f"{where}: no description")
    for link in re.findall(r"\]\(([^)#\s]+)[^)]*\)", text):
        if "://" not in link and not (path.parent / link).exists():
            errors.append(f"{where}: no file {link}")
    for name in re.findall(r"\*\*([a-z-]+)\*\*(?: principle)? skill", text):
        if name != "name" and not {name, f"principle-{name}"} & skills:
            errors.append(f"{where}: no skill {name}")
print("\n".join(errors) or f"ok: {len(skills)} skills")
sys.exit(bool(errors))
