#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
TARGET="$HOME/.claude"
SOURCE="$ROOT/claude"

mkdir -p "$TARGET"

backup_if_exists() {
  local path="$1"
  if [[ -e "$path" ]]; then
    cp "$path" "$path.pre-dotfiles-$STAMP"
  fi
}

backup_if_exists "$TARGET/CLAUDE.md"
backup_if_exists "$TARGET/settings.json"

rsync -a "$SOURCE/CLAUDE.md" "$TARGET/"
rsync -a "$SOURCE/settings.json" "$TARGET/"
for dir in rules skills agents hooks statusline scripts templates project-template; do
  if [[ -d "$SOURCE/$dir" ]]; then
    mkdir -p "$TARGET/$dir"
    rsync -a "$SOURCE/$dir/" "$TARGET/$dir/"
  fi
done

chmod +x "$TARGET"/hooks/*.sh "$TARGET"/statusline/*.sh "$TARGET"/scripts/*.sh 2>/dev/null || true

echo "Installed Claude config into $TARGET"
