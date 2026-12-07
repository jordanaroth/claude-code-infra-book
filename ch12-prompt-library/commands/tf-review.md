---
title: Terraform security and quality review
validated: 2025-03-15
cc_version: "claude-3-5-sonnet-20241022"
prevents: "Missed hardcoded secrets, missing tags, improper IAM, no variable validation"
---

Review the Terraform file or module at: $ARGUMENTS

Check every item in this exact order. Do not skip items. Do not summarize — report each item's finding individually.

1. Hardcoded secrets: scan for any string literals that look like keys, passwords, tokens, or credentials. Report line numbers.
2. Missing required tags: every resource must have Environment, Owner, and CostCenter tags. Report any resource missing one or more.
3. IAM over‑permissioning: flag any policy using "*" as Action or Resource without a justifying comment.
4. Encryption at rest: flag any storage resource (S3, EBS, RDS, DynamoDB) without explicit encryption configuration.
5. Public exposure: flag any resource with public access enabled or `0.0.0.0/0` ingress rules.
6. Variable validation: flag any variable that accepts sensitive values without a validation block.
7. count vs for_each: flag any use of `count` on resources that would be better keyed with `for_each`.
8. Deprecated syntax: flag any use of heredoc syntax for policies; prefer `jsonencode()`.

After the checklist, provide a one‑paragraph summary of the risk level (Low/Medium/High) and the most critical finding.
