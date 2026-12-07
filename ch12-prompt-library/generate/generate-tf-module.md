---
title: Generate new Terraform module scaffold
validated: 2025-03-20
cc_version: "claude-3-5-sonnet-20241022"
prevents: "Modules shipped without required tags, missing backend config, no variable validation"
tags: [terraform, generate, scaffold]
---

Generate a new Terraform module for: $ARGUMENTS

Requirements — all are non‑negotiable:

1. File structure: main.tf, variables.tf, outputs.tf, versions.tf. No single‑file modules.
2. Backend: include a remote state backend block using S3 with DynamoDB locking. Use variables for bucket name and key.
3. Required tags: every resource must pass the following tags through a `local.common_tags` map containing Environment, Owner, CostCenter, and ManagedBy = "terraform".
4. Variable validation: every variable that accepts an environment name must validate against a known list. Every variable that accepts an AWS region must validate format.
5. No inline secrets: no default values that look like credentials. No hardcoded account IDs.
6. Provider version constraints: use `~>` constraints in versions.tf, not `>=`.
7. Output descriptions: every output block must have a description attribute.

After generating the module, list any of the above requirements you could not satisfy, and explain why. If you satisfied all requirements, say so explicitly.
