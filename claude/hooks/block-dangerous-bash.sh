#!/usr/bin/env bash
set -euo pipefail
python3 -c '
import json
import re
import sys

try:
    data = json.load(sys.stdin)
except Exception:
    raise SystemExit(0)

command = ((data.get("tool_input") or {}).get("command") or "").strip()
if not command:
    raise SystemExit(0)

patterns = [
    (r"(^|[;&|]\s*)(sudo\s+)?rm\s+-rf\s+/(\s|$)", "Blocked dangerous system delete command."),
    (r"(^|[;&|]\s*)(sudo\s+)?rm\s+-rf\s+~([/\s]|$)", "Blocked dangerous home directory delete command."),
    (r"(^|[;&|]\s*)(sudo\s+)?shutdown\b", "Blocked system shutdown command."),
    (r"(^|[;&|]\s*)(sudo\s+)?reboot\b", "Blocked system reboot command."),
    (r"(^|[;&|]\s*)(sudo\s+)?halt\b", "Blocked system halt command."),
    (r"(^|[;&|]\s*)mkfs(\.|\s)", "Blocked filesystem formatting command."),
    (r"(^|[;&|]\s*)dd\s+if=", "Blocked raw disk copy command."),
    (r":\(\)\s*\{\s*:\|:&\s*\};:", "Blocked fork bomb command."),
]

for pattern, reason in patterns:
    if re.search(pattern, command):
        print(json.dumps({
            "hookSpecificOutput": {
                "hookEventName": "PreToolUse",
                "permissionDecision": "deny",
                "permissionDecisionReason": reason,
            }
        }))
        raise SystemExit(0)

raise SystemExit(0)
' 
