# Private Dotfiles Manifest For Claude

Track these in a private dotfiles repo:
- `CLAUDE.md`
- `settings.json`
- `rules/`
- `skills/`
- `agents/`
- `hooks/`
- `statusline/`
- `templates/`
- `scripts/`
- `project-template/`

Do not track runtime folders like these:
- `sessions/`
- `session-env/`
- `projects/`
- `plans/`
- `debug/`
- `telemetry/`
- `file-history/`
- `shell-snapshots/`
- `backups/`

Best sync pattern:
- Keep the repo somewhere like `~/dotfiles/claude/`
- Symlink the tracked folders and files into `~/.claude`
- Keep machine-only secrets out of git
