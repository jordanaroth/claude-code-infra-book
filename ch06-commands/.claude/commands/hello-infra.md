---
description: Verify a Terraform module meets team standards before PR
argument-hint: <module-path>
allowed-tools: Bash, Read
---

Review the Terraform module at `$1` for the following issues.
Output a findings table with columns: Issue, Severity, File, Line.

Check for:
- Missing required tags: Environment, Owner, CostCenter, ManagedBy
- Hardcoded AWS account IDs or ARNs
- IAM policies without resource-level constraints
- S3 buckets without encryption or versioning enabled
- Missing `prevent_destroy` on stateful resources
