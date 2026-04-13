#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
CODEX_TARGET="$HOME/.codex"
CODEX_SOURCE="$ROOT/codex"
SKILL_TARGET="$HOME/.agents/skills"
SKILL_SOURCE="$ROOT/agents/skills"

mkdir -p "$CODEX_TARGET" "$HOME/.agents"

backup_if_exists() {
  local path="$1"
  if [[ -e "$path" ]]; then
    cp "$path" "$path.pre-dotfiles-$STAMP"
  fi
}

backup_if_exists "$CODEX_TARGET/AGENTS.md"
backup_if_exists "$CODEX_TARGET/config.toml"

rsync -a "$CODEX_SOURCE/AGENTS.md" "$CODEX_TARGET/"
rsync -a "$CODEX_SOURCE/config.toml" "$CODEX_TARGET/"
for dir in rules agents scripts templates; do
  if [[ -d "$CODEX_SOURCE/$dir" ]]; then
    mkdir -p "$CODEX_TARGET/$dir"
    rsync -a "$CODEX_SOURCE/$dir/" "$CODEX_TARGET/$dir/"
  fi
done

if [[ -d "$SKILL_SOURCE" ]]; then
  mkdir -p "$SKILL_TARGET"
  rsync -a "$SKILL_SOURCE/" "$SKILL_TARGET/"
fi

chmod +x "$CODEX_TARGET"/scripts/*.sh 2>/dev/null || true

echo "Installed Codex config into $CODEX_TARGET and user skills into $SKILL_TARGET"
