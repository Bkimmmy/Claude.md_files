# Global Claude Setup

Keep this file short.

My always-on global rules live in `~/.claude/rules/` and load in every project.
Use them as the main source of truth for:
- easy 8th grade explanations
- kind pushback and better suggestions
- official API doc checks when details are unclear
- targeted MCP use so context stays clean
- scalable architecture and clean file structure
- same-page planning before major work
- smart compact reminders at natural breakpoints in long sessions
- end-goal framing, examples, function testing, and git workflow
- project change logging, frontend style consistency, mocks, and workflow suggestions
- smart use of helper subagents for review, browser testing, and API doc research

My reusable global skills live in `~/.claude/skills/`.
Use `search-first` when a task depends on external docs, APIs, libraries, or current information and verified research should happen before coding.

Project `CLAUDE.md` files should add repo-specific facts, commands, and conventions.
They should not fight these global rules.
