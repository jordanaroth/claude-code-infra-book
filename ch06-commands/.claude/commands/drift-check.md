---
description: Run drift detection for a named environment and summarize findings
argument-hint: <environment-name>
allowed-tools: Bash, Read
---

<!-- last-reviewed: 2025-01, cc-version: 1.x, owner: @platform -->

You are analyzing infrastructure drift for the **$1** environment.

Backend configuration:
@environments/$1/backend.tf

Current Terraform plan output (exit code 2 means drift exists):
!cd environments/$1 && terraform plan -detailed-exitcode -no-color 2>&1 || true

Summarize:
1. Which resources have drift (changed, added, or destroyed)
2. Which drifted resources are stateful (databases, S3 buckets, EBS volumes, IAM roles)
3. Severity assessment: is this drift likely from manual console changes, or does it suggest a state corruption?

Output as a numbered list, stateful resources flagged with ⚠️.
