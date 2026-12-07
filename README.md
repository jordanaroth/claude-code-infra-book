# Claude Code for Infrastructure — Companion Repo

**Repo:** https://github.com/jordanaroth/claude-code-infra-book

Templates, slash commands, CI workflows, MCP configs, and prompts from
*Claude Code for Infrastructure* by Jordan Roth.

> Adapt these before production use. See [COMPATIBILITY.md](./COMPATIBILITY.md)
> for what still matches current Claude Code and what to re-check.

## Layout

| Folder | Contents |
|--------|----------|
| `ch02-setup/` | Full `CLAUDE.md`, `.claude/settings.json`, `.gitignore` |
| `ch03-terraform/` | Module scaffold prompt, HCL samples, `.tflint.hcl` |
| `ch04-refactor/` | Refactor / `moved` prompts, plan CI excerpt |
| `ch05-review/` | Review prompt, IAM checklist, normalize script, GH/GL CI |
| `ch06-commands/` | Slash commands under `.claude/commands/` |
| `ch07-cicd/` | Terraform GitHub Actions + GitLab CI |
| `ch08-packer/` | Packer HCL2 reference |
| `ch09-architecture/` | Well-Architected / blast-radius / ticket prompts |
| `ch10-incidents/` | Incident context, rollback, postmortem prompts |
| `ch11-mcp/` | `.mcp.json` examples + readonly IAM |
| `ch12-prompt-library/` | Personal prompt-library patterns |
| `ch13-team-adoption/` | Pilot charter, shared CLAUDE.md, PR checklist |
| `ch14-reference/` | Appendix CLAUDE.md variants, commands, settings, MCP |
| `appendix/` | Extra workflows, gitignore, tags, prompting patterns |

## Quick start

1. Copy `ch02-setup/CLAUDE.md` and `ch02-setup/.claude/settings.json` into an infra repo.
2. Add slash commands from `ch06-commands/.claude/commands/`.
3. Start MCP read-only using a `ch11-mcp/.mcp.json.*.example` file renamed to `.mcp.json`.
4. Read `COMPATIBILITY.md` before pinning models or MCP packages.

## License

Examples are for readers of the book. Use and adapt in your own repos.
