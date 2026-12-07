---
description: Security, tags, and policy review for changes since branching from main
argument-hint: (no arguments — runs against current branch diff)
allowed-tools: Bash, Read
model: claude-opus-4-5
---

<!-- last-reviewed: 2025-01, cc-version: 1.x, owner: @platform -->

Review the following Terraform changes for security and compliance issues.

Git diff against main:
!git diff main...HEAD -- '*.tf' 2>&1 || echo 'git diff failed: check branch state'

Current module file list:
!find . -name '*.tf' -not -path '*/.terraform/*' 2>&1 || true

Check for all of the following. Do not skip a category because no examples appeared:
1. IAM policies without resource-level scope (`"Resource": "*"`)
2. Hardcoded AWS account IDs, ARNs, or IP addresses that should be variables or data sources
3. S3 buckets missing `server_side_encryption_configuration` or `versioning` blocks
4. Resources missing any of the mandatory tags: Environment, Owner, CostCenter, ManagedBy
5. `count` or `for_each` meta-arguments on resources that could cause unintended destroy-and-recreate
6. Security groups with `0.0.0.0/0` ingress on ports other than 80 and 443
7. Missing `prevent_destroy = true` on RDS, S3, and ElastiCache resources

Output a findings table:
| Issue | Severity | File | Line | Recommendation |

After the table: a one-paragraph summary of whether this change is safe to merge, risky but acceptable with noted mitigations, or blocked pending fixes.
