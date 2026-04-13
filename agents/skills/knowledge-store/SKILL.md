---
name: knowledge-store
description: Use when an important project change should be logged with timestamp, goal, changed files, summary, and follow-up in a shared JSONL change log.
---

Default log path order:
1. `.claude/changes.jsonl` if the project already uses Claude files
2. `.codex/changes.jsonl` otherwise

Preferred helper:
- `~/.codex/scripts/log-change.sh "Goal" "file1,file2" "Summary" "Follow-up"`

Each entry should include:
- timestamp
- goal
- files_changed
- summary
- follow_up
