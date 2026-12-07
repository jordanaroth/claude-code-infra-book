<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

# Claude Code Pilot Charter — [Team Name]

**Status:** Active  
**Start:** YYYY-MM-DD  
**End:** YYYY-MM-DD (hard cutoff — no extensions without a new charter)

## Scope

- **Repo:** `github.com/your-org/your-infra-repo`
- **Branches:** All feature branches; PRs to `main` only — no direct pushes

## Participants (opt-in only)

- @engineer-one — pilot lead
- @engineer-two
- @engineer-three

## What We Are Testing

1. Whether Claude Code reduces cycle time on Terraform PR drafts without increasing rollback rate
2. Whether shared CLAUDE.md conventions are sufficient to prevent destructive commands

## Success Criteria

- PR cycle time for infra changes improves or holds flat over the pilot period
- Zero security incidents (leaked credentials, unauthorized applies, out-of-scope API calls)
- At least two participants willing to expand the pilot at the four‑week retro

## Failure Criteria (pilot ends immediately if any of these happen)

- Any apply against production without a human reading the plan first
- Any credential stored in a Claude session transcript
- Rollback rate on Claude‑assisted PRs exceeds baseline by more than 20%

## Artifacts

- Pre-pilot baseline metrics captured by YYYY-MM-DD
- Shared CLAUDE.md merged to repo by YYYY-MM-DD
- Retro doc produced by pilot end date
