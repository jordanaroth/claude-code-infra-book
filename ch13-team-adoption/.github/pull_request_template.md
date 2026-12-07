<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

## Claude Code Checklist (required for Claude-assisted PRs)

If this PR was drafted or modified with Claude Code assistance, confirm the following:

- [ ] I read the full `tofu plan` output before any apply was run
- [ ] I can explain every resource being created, modified, or destroyed in plain English
- [ ] No credentials, account IDs, or sensitive values appear in the Claude session transcript
- [ ] Changes to IAM, security groups, lifecycle rules, or deletion protection were reviewed
      explicitly (not just scanned)
- [ ] The `Assisted-by: claude-code` trailer is present in at least one commit message
