#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_NAME="shortdrama-lite-pipeline"
SKILL_SOURCE="$ROOT_DIR/skills/$SKILL_NAME"
TARGET_DIRS=(
  "$HOME/.codex/skills"
  "$HOME/.claude/skills"
  "$HOME/.openclaw/skills"
  "$HOME/.agents/skills"
)
LEGACY_NAMES=(
  "novel-to-shortdrama-script"
  "shortdrama-prompt-groups"
  "storyboard-lite"
)

if [[ ! -f "$SKILL_SOURCE/SKILL.md" ]]; then
  echo "Missing skill file: $SKILL_SOURCE/SKILL.md" >&2
  exit 1
fi

remove_legacy_link() {
  local target_dir="$1"
  local legacy_name="$2"
  local link_path="$target_dir/$legacy_name"
  local target=""

  [[ -L "$link_path" ]] || return 0
  target="$(readlink "$link_path")"

  case "$target" in
    "$ROOT_DIR"/skills/*|*/video-agent-skills/skills/*)
      rm "$link_path"
      echo "Removed legacy $link_path -> $target"
      ;;
  esac
}

install_link() {
  local target_dir="$1"
  local link_path="$target_dir/$SKILL_NAME"

  mkdir -p "$target_dir"

  for legacy_name in "${LEGACY_NAMES[@]}"; do
    remove_legacy_link "$target_dir" "$legacy_name"
  done

  if [[ -L "$link_path" ]]; then
    rm "$link_path"
  elif [[ -e "$link_path" ]]; then
    echo "Skip existing non-symlink: $link_path" >&2
    return 0
  fi

  ln -s "$SKILL_SOURCE" "$link_path"
  echo "Installed $link_path -> $SKILL_SOURCE"
}

for target_dir in "${TARGET_DIRS[@]}"; do
  install_link "$target_dir"
done

echo "Done."
