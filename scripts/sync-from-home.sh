#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

sync_file() {
  local src="$1"
  local dst_dir="$2"
  mkdir -p "$dst_dir"
  rsync -a \
    --exclude='*.backup.*' \
    --exclude='*.pre-dotfiles-*' \
    "$src" "$dst_dir/"
}

sync_dir() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  rsync -a --delete \
    --exclude='*.backup.*' \
    --exclude='*.pre-dotfiles-*' \
    "$src/" "$dst/"
}

# Claude
mkdir -p "$ROOT/claude"
sync_file "$HOME/.claude/CLAUDE.md" "$ROOT/claude"
sync_file "$HOME/.claude/settings.json" "$ROOT/claude"
for dir in rules skills agents hooks statusline scripts templates project-template; do
  if [[ -d "$HOME/.claude/$dir" ]]; then
    sync_dir "$HOME/.claude/$dir" "$ROOT/claude/$dir"
  fi
done

# Codex
mkdir -p "$ROOT/codex"
sync_file "$HOME/.codex/AGENTS.md" "$ROOT/codex"
sync_file "$HOME/.codex/config.toml" "$ROOT/codex"
for dir in rules agents scripts templates; do
  if [[ -d "$HOME/.codex/$dir" ]]; then
    sync_dir "$HOME/.codex/$dir" "$ROOT/codex/$dir"
  fi
done

# Sanitize shared Codex config so laptop-specific trusted project paths do not
# get copied into the portable dotfiles repo.
python3 - <<'PY' "$ROOT/codex/config.toml"
from pathlib import Path
import sys

path = Path(sys.argv[1])
lines = path.read_text().splitlines()
cleaned = []
skip = False

for line in lines:
    stripped = line.strip()
    if stripped.startswith("[projects."):
        skip = True
        continue
    if skip:
        if stripped.startswith("[") and not stripped.startswith("[projects."):
            skip = False
            cleaned.append(line)
        elif stripped == "":
            continue
        else:
            continue
    else:
        cleaned.append(line)

text = "\n".join(cleaned).strip() + "\n"
path.write_text(text)
PY

# Sanitize shared Codex execpolicy rules so machine-specific path allowances do
# not ship to other laptops.
python3 - <<'PY' "$ROOT/codex/rules/default.rules"
from pathlib import Path
import sys

path = Path(sys.argv[1])
lines = path.read_text().splitlines()
cleaned = [line for line in lines if "/Users/" not in line]
path.write_text("\n".join(cleaned).rstrip() + "\n")
PY

# User skills for Codex
mkdir -p "$ROOT/agents"
if [[ -d "$HOME/.agents/skills" ]]; then
  sync_dir "$HOME/.agents/skills" "$ROOT/agents/skills"
fi

echo "Synced Claude and Codex config into $ROOT"
