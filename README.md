# Agent config

Shared global config for Pi and Claude.

## Install

```bash
./install.sh
```

The installer symlinks:

- `AGENTS.md` -> `~/.pi/agent/AGENTS.md`
- `AGENTS.md` -> `~/.claude/CLAUDE.md`
- `pi/settings.json` -> `~/.pi/agent/settings.json`
- `claude/settings.json` -> `~/.claude/settings.json`
- `skills/*` -> `~/.agents/skills/*` and `~/.claude/skills/*`

Existing files are moved to `*.bak.<timestamp>`.
