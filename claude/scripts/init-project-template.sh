#!/usr/bin/env bash
set -euo pipefail

src="$HOME/.claude/project-template"
dst="${1:-$PWD}"

mkdir -p "$dst/.claude" "$dst/mocks" "$dst/examples"

copy_if_missing() {
  local from="$1"
  local to="$2"
  if [[ -e "$to" ]]; then
    echo "skip  $to"
  else
    cp "$from" "$to"
    echo "create $to"
  fi
}

copy_if_missing "$src/CLAUDE.md" "$dst/CLAUDE.md"
copy_if_missing "$src/.claude/settings.json" "$dst/.claude/settings.json"
copy_if_missing "$src/.claude/changes.jsonl" "$dst/.claude/changes.jsonl"
copy_if_missing "$src/mocks/.gitkeep" "$dst/mocks/.gitkeep"
copy_if_missing "$src/examples/.gitkeep" "$dst/examples/.gitkeep"

echo "Project template install complete."
