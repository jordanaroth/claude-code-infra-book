<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

# Infrastructure Standards

## Toolchain
- We use **OpenTofu >= 1.7**, not Terraform. All commands use `tofu`, not `terraform`.
- Never run `tofu apply`, `tofu destroy`, or `tofu workspace delete`. Plan only.
- The lock file is source of truth for provider versions. Do not update it.

## Provider Pins
