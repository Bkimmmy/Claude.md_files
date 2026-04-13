#!/usr/bin/env bash
set -euo pipefail

src="$HOME/.claude/project-template"
dst="${1:-$PWD}"

if [[ ! -d "$src" ]]; then
  echo "Claude project template not found at $src" >&2
  exit 1
fi

"$HOME/.claude/scripts/init-project-template.sh" "$dst"
mkdir -p "$dst/.codex"

if [[ ! -e "$dst/.codex/config.toml" ]]; then
  cat > "$dst/.codex/config.toml" <<'TOML'
#:schema https://developers.openai.com/codex/config-schema.json

[agents]
max_threads = 6
max_depth = 1
TOML
  echo "create $dst/.codex/config.toml"
else
  echo "skip  $dst/.codex/config.toml"
fi

echo "Cross-tool project template install complete."
