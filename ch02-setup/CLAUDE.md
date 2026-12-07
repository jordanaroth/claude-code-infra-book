<!-- From *Claude Code for Infrastructure* by Jordan Roth. Adapt before using in production. -->

# CLAUDE.md — Platform Infrastructure Repo

## Repo Structure

```
infra/
├── environments/          # live accounts — each subdir is a deployable environment
│   ├── prod/
│   ├── staging/
│   └── dev/
├── modules/               # reusable modules — NOT directly deployable
│   ├── vpc/
│   ├── s3-secure/         # use this for ALL S3 buckets — never write an aws_s3_bucket directly
│   └── iam-role/
└── global/                # account-level resources (Route53 zones, org SCPs)
```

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

```hcl
tags = {
  cost_center   = var.cost_center   # sourced from tfvars, never hardcoded
  environment   = var.environment
  team          = "platform"
  managed_by    = "terraform"
}
```

## Working with Modules

- **S3 buckets**: always use `modules/s3-secure`, source = `"../../modules/s3-secure"` from environments
- **VPCs**: always use `modules/vpc` — never write `aws_vpc` directly in an environment
- **IAM roles**: always use `modules/iam-role` — never write `aws_iam_role` with inline policies

## Allowed Actions

You may run: `make plan`, `make validate`, `make fmt`, `tofu fmt`, `tflint`, `git diff`, `git log`

## Forbidden Actions

- **Never run `make apply`, `tofu apply`, `terraform apply`, or any command that modifies live state**
- Never run `tofu destroy` or `tofu state rm`
- Never read or modify `*.tfstate` files directly
- Never read `*.tfvars` files — ask me to confirm variable values if you need them
- Never create AWS resources outside of Terraform (no `aws` CLI create/put/delete calls)

## Notes

- If you're unsure which module to use, ask — don't invent a new resource type
- Plan output is always safe to read and discuss; apply output may contain secrets
