---
title: Terraform module full security review
validated: 2025-03-20
cc_version: "claude-3-5-sonnet-20241022"
prevents: "Overly confident summary reviews that miss line‑level issues"
tags: [terraform, security, review]
---

Review the Terraform at: $ARGUMENTS

Report each of the following items explicitly. For each item, state: PASS, FAIL (with line numbers), or N/A (with reason).

1. No hardcoded credentials: no string that resembles an API key, password, or token appears as a literal value.
2. No wildcard IAM actions: `"*"` in Action is flagged unless a comment justifies it.
3. No wildcard IAM resources: `"*"` in Resource is flagged unless the policy type requires it.
4. Encryption at rest enabled: all S3 buckets, EBS volumes, RDS instances, and DynamoDB tables declare explicit encryption.
5. No public access without explicit acknowledgment: S3 bucket public access blocks are present; security groups have no `0.0.0.0/0` ingress on management ports.
6. Required tags present: Environment, Owner, CostCenter on all taggable resources.
7. Variable validation blocks: any variable that accepts credentials, ARNs, or environment names has a validation block with a meaningful error message.
8. No deprecated patterns: `template_file` data source replaced by `templatefile()`, heredoc policies replaced by `jsonencode()`.

After the numbered findings, write a Risk Summary: overall risk level (Low/Medium/High) and the single most urgent finding.
