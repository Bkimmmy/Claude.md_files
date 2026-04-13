# AI Agent Dotfiles

This repo holds the portable parts of the global Claude Code and Codex setup.

## What It Includes

- `claude/` -> global Claude config, rules, skills, agents, hooks, status line, templates, and project starter
- `codex/` -> global Codex config, agents, rules, scripts, and templates
- `agents/skills/` -> global Codex user skills
- `scripts/install.sh` -> installs both Claude and Codex config on a machine
- `scripts/sync-from-home.sh` -> refreshes this repo from the live setup on the current laptop

## First Install On Another Laptop

```bash
mkdir -p ~/dotfiles
git clone <private-repo-url> ~/dotfiles/ai-agents
~/dotfiles/ai-agents/scripts/install.sh
```

Then restart Claude Code and Codex.

## Updating From This Laptop

```bash
~/dotfiles/ai-agents/scripts/sync-from-home.sh
cd ~/dotfiles/ai-agents
git add .
git commit -m "Update AI agent config"
git push
```

## Updating The Other Laptop

```bash
cd ~/dotfiles/ai-agents
git pull
~/dotfiles/ai-agents/scripts/install.sh
```

## Notes

- This repo intentionally skips logs, sessions, caches, auth files, and other runtime junk.
- The sync script sanitizes Codex exports so machine-specific trusted project paths and local-only allow rules do not get pushed to other laptops.
