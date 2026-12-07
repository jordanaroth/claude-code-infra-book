---
description: Estimate monthly cost delta for current branch changes using Infracost
argument-hint: (no arguments — runs against current working directory)
allowed-tools: Bash
model: claude-3-5-sonnet-20241022
---

<!-- last-reviewed: 2025-01, cc-version: 1.x, owner: @platform -->

Analyze the infrastructure cost impact of the current Terraform changes.

Pre-flight check:
!test -n "$INFRACOST_API_KEY" && echo "API key present" || echo "ERROR: INFRACOST_API_KEY is not set — cost check will fail"

Current cost breakdown (JSON):
!infracost breakdown --path . --format json 2>&1 || echo "infracost failed: check API key and Terraform init state"

Produce a cost-delta summary table:
| Resource | Type | Monthly Before | Monthly After | Delta |

After the table:
- Total monthly delta (+ or -)
- Flag any single resource with a monthly delta over $50 with ⚠️ and explain why it's expensive
- If total delta exceeds $200/month, add a REVIEW REQUIRED banner at the top of the response

Be precise: use the numbers from the JSON. Do not estimate or interpolate.
