<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

## Toolchain

- **Runtime**: OpenTofu 1.8.x (not terraform — we migrated in Q3 2024)
- **Invocation**: always use `make` targets, not raw tofu commands
  - `make plan ENV=staging` — runs tofu init + plan for the named environment
  - `make validate` — runs tofu validate + tflint + checkov
  - `make fmt` — runs tofu fmt -recursive
- **Linting**: tflint (`.tflint.hcl` in repo root), checkov for security scanning
- **Pre-commit**: hooks installed via `.pre-commit-config.yaml` — run `pre-commit install` after clone

## Remote State

- Backend: S3 + DynamoDB locking
- Bucket: `company-tf-state-{account_id}` (account-specific)
- Key pattern: `{environment}/terraform.tfstate`
- Config: each environment directory has a `backend.hcl` — pass it with `-backend-config=backend.hcl`

## Naming Conventions

- Resources: `{team}-{environment}-{resource_type}-{descriptor}` (e.g., `platform-staging-sg-bastion`)
- Modules: snake_case, match the directory name under `modules/`
- Variables: snake_case, no abbreviations except well-known ones (vpc, iam, s3)

## Required Tags (every resource must have these)
