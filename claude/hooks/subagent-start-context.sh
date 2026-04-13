#!/usr/bin/env bash
set -euo pipefail
python3 - <<'PY'
import json
payload = {
    "hookSpecificOutput": {
        "hookEventName": "SubagentStart",
        "additionalContext": (
            "Global user rules are active. Keep results clear and direct. "
            "Use easy language in summaries, push back when you find a better option, "
            "prefer official docs for API facts, and return only the highest-signal findings."
        )
    }
}
print(json.dumps(payload))
PY
