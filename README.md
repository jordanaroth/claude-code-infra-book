# Claude Code for Infrastructure — Companion Repo

**Published book URL:** https://github.com/jordanroth/claude-code-infra-book

Code examples, templates, and configs from
*Claude Code for Infrastructure* by Jordan Roth.

> **These are starting points, not drop-in production configs.**
> Adjust module layout, state backends, provider versions, IAM scopes,
> and security constraints to match your environment.

## Layout

```
ch02-setup/          CLAUDE.md, settings.json, .gitignore
ch03-terraform/      Module scaffold prompts + HCL patterns
ch04-refactor/       moved-block prompts + plan CI excerpt
ch05-review/         Review prompts, normalize script, GH/GL CI
ch06-commands/       Slash commands (.claude/commands/)
ch07-cicd/           GitHub Actions / GitLab CI skeletons
ch08-packer/         Packer HCL2 quick reference
ch09-architecture/   Well-Architected review prompts
ch10-incidents/      Incident context + rollback + postmortem prompts
ch11-mcp/            .mcp.json examples + readonly IAM
ch12-prompt-library/ Personal prompt-library structure
ch13-team-adoption/  Pilot charter, shared CLAUDE.md, PR checklist
ch14-reference/      Appendix templates (CLAUDE.md variants, MCP, permissions)
appendix/            Extra HCL / gitignore / tag schema from back matter
```

## Book

Amazon KDP: *Claude Code for Infrastructure: Production Playbooks for Shipping Terraform, CI/CD, and IaC with an AI Pair Programmer*

Author site: [compuru.com](https://compuru.com) · LinkedIn: [jordanaroth](https://www.linkedin.com/in/jordanaroth)

## License

Examples are provided as-is for readers of the book. Use and adapt freely in your own repos.
Attribution appreciated but not required.
