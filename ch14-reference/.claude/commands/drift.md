<!-- .claude/commands/drift.md -->
Run: `tofu plan -refresh-only 2>&1 | tee drift.txt`

Read drift.txt and:
1. List every resource that has drifted (changed out-of-band since last apply).
2. For each drifted resource, state: what changed, whether it's security-relevant, and whether a `tofu apply -refresh-only` would safely reconcile it.
3. Flag any drift in IAM, security groups, S3 bucket policies, or KMS key policies as HIGH RISK.
4. Do not suggest apply. Produce a drift report only.
Module: $ARGUMENTS
