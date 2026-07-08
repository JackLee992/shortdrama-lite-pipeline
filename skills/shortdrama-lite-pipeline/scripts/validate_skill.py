#!/usr/bin/env python3
from __future__ import annotations

import pathlib
import re
import sys


ROOT = pathlib.Path(__file__).resolve().parents[1]


def fail(message: str) -> None:
    print(f"ERROR: {message}", file=sys.stderr)
    sys.exit(1)


def main() -> None:
    skill = ROOT / "SKILL.md"
    agent = ROOT / "agents" / "openai.yaml"
    refs = [
        ROOT / "references" / "script-adaptation.md",
        ROOT / "references" / "prompt-groups.md",
    ]

    for path in [skill, agent, *refs]:
        if not path.is_file():
            fail(f"missing required file: {path.relative_to(ROOT)}")

    text = skill.read_text(encoding="utf-8")
    match = re.search(r"^---\n(.*?)\n---", text, re.DOTALL)
    if not match:
        fail("SKILL.md is missing YAML frontmatter")
    frontmatter = match.group(1)
    if "name: shortdrama-lite-pipeline" not in frontmatter:
        fail("SKILL.md frontmatter name must be shortdrama-lite-pipeline")
    if "description:" not in frontmatter:
        fail("SKILL.md frontmatter description is missing")

    for ref in ["references/script-adaptation.md", "references/prompt-groups.md"]:
        if ref not in text:
            fail(f"SKILL.md does not mention {ref}")

    agent_text = agent.read_text(encoding="utf-8")
    if "$shortdrama-lite-pipeline" not in agent_text:
        fail("agents/openai.yaml default_prompt must mention $shortdrama-lite-pipeline")
    if "allow_implicit_invocation: false" not in agent_text:
        fail("agents/openai.yaml must disable implicit invocation")

    print("Skill validation passed")


if __name__ == "__main__":
    main()
