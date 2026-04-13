#!/usr/bin/env bash
set -euo pipefail

input=$(cat)

python3 - <<'PY' "$input"
import json
import os
import subprocess
import sys

raw = sys.argv[1] if len(sys.argv) > 1 else '{}'
try:
    data = json.loads(raw)
except Exception:
    print('Claude')
    raise SystemExit(0)

model = (((data.get('model') or {}).get('display_name')) or ((data.get('model') or {}).get('id')) or 'Claude')
workspace = data.get('workspace') or {}
dir_path = workspace.get('current_dir') or data.get('cwd') or ''
project_dir = workspace.get('project_dir') or dir_path
folder = os.path.basename(dir_path.rstrip('/')) or dir_path or 'unknown'

cost = (data.get('cost') or {}).get('total_cost_usd')
added = (data.get('cost') or {}).get('total_lines_added')
removed = (data.get('cost') or {}).get('total_lines_removed')

branch = ''
if dir_path:
    try:
        branch = subprocess.check_output(
            ['git', '-C', dir_path, 'rev-parse', '--abbrev-ref', 'HEAD'],
            stderr=subprocess.DEVNULL,
            text=True,
        ).strip()
    except Exception:
        branch = ''

parts = [model, folder]
if branch:
    parts.append(f'branch:{branch}')
if isinstance(cost, (int, float)):
    parts.append(f'cost:${cost:.3f}')
if isinstance(added, int) or isinstance(removed, int):
    parts.append(f'delta:+{int(added or 0)}/-{int(removed or 0)}')
if project_dir and project_dir != dir_path:
    parts.append(f'root:{os.path.basename(project_dir.rstrip("/")) or project_dir}')

print(' | '.join(parts))
PY
