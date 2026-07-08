#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_DIR="$ROOT_DIR/skills/shortdrama-lite-pipeline"

bash -n "$ROOT_DIR/install.sh"
python3 "$SKILL_DIR/scripts/validate_skill.py"

for legacy in novel-to-shortdrama-script shortdrama-prompt-groups storyboard-lite; do
  if [[ -d "$ROOT_DIR/skills/$legacy" ]]; then
    echo "Legacy skill directory should not exist: skills/$legacy" >&2
    exit 1
  fi
done

echo "Repository validation passed"
