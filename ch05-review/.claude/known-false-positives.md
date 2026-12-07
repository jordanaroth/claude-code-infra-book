<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

# Known False Positives — prod-network repo

- SG rule 0.0.0.0/0 on `aws_security_group.bastion`: intentional, documented in
  runbook ADR-007. Do not flag.
- S3 bucket `tf-state-*` without access logging: logging goes to a central
  account bucket not visible in this diff. Do not flag.
- IAM role `legacy-cross-account-*`: wildcard Resource is intentional for
  cross-account assume-role federation. Flagged in risk register. Do not flag.
