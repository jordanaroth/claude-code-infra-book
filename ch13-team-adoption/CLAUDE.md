<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

# Infrastructure Repo — Claude Code Standards

@includes/aws-conventions.md

## Toolchain

- Use OpenTofu for all new modules. Terraform only for modules locked to registry providers
  not yet available in the OpenTofu registry.
- State is managed via S3 + DynamoDB. Never edit state files directly. Never run
  `terraform state rm` or `tofu state mv` without a paired runbook entry.
- Formatting: always run `tofu fmt -recursive` before committing HCL.

## Forbidden Commands

The following must never be run without explicit human confirmation outside this session:

- `tofu apply` or `terraform apply` (any flags)
- `tofu destroy` or `terraform destroy`
- `aws iam create-access-key`
- `aws iam attach-role-policy` with AdministratorAccess or PowerUserAccess
- `kubectl delete` on any namespace other than `dev-*`
- Any `aws s3 rb` (remove bucket) command

## Apply Rule

Claude Code may generate plans and display them. A human must read the plan and type
explicit approval before any apply runs. This is not a preference — it is a team policy.
Autonomous applies are grounds for revoking access to the tool.

## Runbook

See `docs/runbook.md` for account layout, blast-radius matrix, and escalation paths.
