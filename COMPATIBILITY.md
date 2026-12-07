# Compatibility notes (Dec 2026)

This repo mirrors examples from *Claude Code for Infrastructure*. Claude Code
has moved since the manuscript was written. Use the book examples as patterns;
verify against current docs before you commit them to a production repo.

## Still accurate

- Project `CLAUDE.md` at repo root (or `.claude/CLAUDE.md`)
- Shared project settings in `.claude/settings.json`
- Local overrides in `.claude/settings.local.json` (gitignored)
- Slash commands in `.claude/commands/*.md`
- Project MCP servers in `.mcp.json`
- Permission rules shaped like `Bash(tofu plan*)`, `Read(**/*.tf)`, `mcp__server__tool`

## Check before you paste

1. **Model pins in slash-command front matter** (for example `model: claude-opus-4-5`) —
   model IDs change. Prefer omitting `model` or setting whatever your org standardizes on.
2. **MCP server package names** (`@modelcontextprotocol/server-aws`, etc.) —
   packages and install methods change. Prefer current Anthropic MCP docs / your vendor's
   supported servers. Keep **read-only IAM** as the important idea.
3. **`!` shell expansion in command files** — still useful, still dangerous. Never run
   unfamiliar repo commands without reading the file body first (as the book warns).
4. **OpenTofu / Terraform / provider versions** in examples are snapshots. Pin to what
   your lockfile uses.
5. **GitHub Actions action versions** (`actions/checkout@v4`, etc.) — bump to current
   stable majors when you adopt a workflow.

## Official docs

- Settings: https://code.claude.com/docs/en/settings
- Permissions: https://code.claude.com/docs/en/permissions
- MCP: https://code.claude.com/docs/en/mcp
- CLAUDE.md / memory: https://code.claude.com/docs/en/memory
