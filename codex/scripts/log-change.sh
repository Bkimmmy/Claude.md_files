#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 3 ]]; then
  echo "Usage: $0 \"goal\" \"files_changed_csv\" \"summary\" [follow_up]" >&2
  exit 1
fi

goal=$1
files_csv=$2
summary=$3
follow_up=${4:-}

if [[ -f .claude/changes.jsonl || -d .claude ]]; then
  log_file=".claude/changes.jsonl"
elif [[ -f .codex/changes.jsonl || -d .codex ]]; then
  log_file=".codex/changes.jsonl"
else
  mkdir -p .claude
  log_file=".claude/changes.jsonl"
fi

mkdir -p "$(dirname "$log_file")"
timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

python3 - <<'PY' "$timestamp" "$goal" "$files_csv" "$summary" "$follow_up" >> "$log_file"
import json
import sys

timestamp, goal, files_csv, summary, follow_up = sys.argv[1:6]
files = [item.strip() for item in files_csv.split(',') if item.strip()]
entry = {
    "timestamp": timestamp,
    "goal": goal,
    "files_changed": files,
    "summary": summary,
    "follow_up": follow_up,
}
print(json.dumps(entry, separators=(",", ":")))
PY

echo "Logged change to $log_file"
