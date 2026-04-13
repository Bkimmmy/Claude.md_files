# Private Dotfiles Manifest For Codex

Track these in a private dotfiles repo:
- `~/.codex/AGENTS.md`
- `~/.codex/config.toml`
- `~/.codex/rules/`
- `~/.codex/agents/`
- `~/.codex/scripts/`
- `~/.codex/templates/`
- `~/.agents/skills/`

Do not track runtime files and folders like these:
- `~/.codex/logs_*.sqlite*`
- `~/.codex/state_*.sqlite*`
- `~/.codex/sessions/`
- `~/.codex/cache/`
- `~/.codex/tmp/`
- `~/.codex/.tmp/`
- `~/.codex/models_cache.json`
- `~/.codex/auth.json`
- `~/.codex/session_index.jsonl`
- `~/.codex/shell_snapshots/`

Best sync pattern:
- Keep the source repo somewhere like `~/dotfiles/codex/`
- Symlink tracked files into `~/.codex` and `~/.agents/skills`
- Keep secrets and machine-only auth files out of git
