<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

── GENERATE ────────────────────────────────────────────────────────────────
"Create a Terraform module for [resource]. It should:
 - Accept [variables]
 - Output [outputs]
 - Follow [standard/convention]
 - Include validation for [constraints]"

── REVIEW ──────────────────────────────────────────────────────────────────
"Review the attached Terraform for:
 1. Security misconfigurations
 2. Missing required tags
 3. Hardcoded values that should be variables
 4. Any deprecated syntax for provider version ~> 5.0
Return findings as a numbered list with file:line references."

── REFACTOR ────────────────────────────────────────────────────────────────
"Refactor this Terraform to:
 - Extract repeated blocks into a for_each pattern
 - Move hardcoded strings to locals
 - Preserve all existing resource names to avoid state churn
Show a before/after diff, not just the final result."

── DEBUG PLAN OUTPUT ───────────────────────────────────────────────────────
"Analyze this terraform plan output. Identify:
 - Any destructive changes (destroy/replace)
 - The root cause of each change
 - Whether any change looks unintentional
 - What I should verify before applying
[paste plan output]"

── EXPLAIN STATE DRIFT ─────────────────────────────────────────────────────
"Compare this terraform plan output with the last known-good plan.
What drifted? Is this expected drift (manual hotfix) or unexpected drift?
What is the safest remediation path?"

── WRITE CI PIPELINE ───────────────────────────────────────────────────────
"Write a GitHub Actions workflow that:
 - Runs terraform fmt -check, validate, and plan on PRs
 - Posts the plan output as a PR comment
 - Only runs apply on merge to main
 - Uses OIDC for AWS authentication (no static credentials)
 - Caches .terraform directory between steps"

── DOCUMENT A MODULE ───────────────────────────────────────────────────────
"Read this Terraform module and generate:
 - A README.md with usage example, inputs table, and outputs table
 - Inline HCL comments for any non-obvious logic
 - A CHANGELOG entry for the current change"

── GENERATE TESTS ──────────────────────────────────────────────────────────
"Write Terraform test files (*.tftest.hcl) for this module that verify:
 - Required variables are validated correctly
 - Default values produce expected resource names
 - The mock provider returns sensible values
Use mocked providers; do not require live AWS credentials."
