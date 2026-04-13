#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
"$ROOT/scripts/install-claude.sh"
"$ROOT/scripts/install-codex.sh"

echo

echo "All done. Restart Claude Code and Codex on this machine."
