# Drop these into your infra repo

Copy patterns from this companion:

- `ch02-setup/.claude/settings.json` → `.claude/settings.json`
- `ch06-commands/.claude/commands/*` → `.claude/commands/`
- `ch02-setup/CLAUDE.md` or a `ch14-reference/CLAUDE.md.*` variant → `CLAUDE.md`
- `ch11-mcp/.mcp.json.*.example` → `.mcp.json` (start read-only)

Never commit API keys. Keep `.claude/settings.local.json` gitignored.
