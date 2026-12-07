---
description: Run a Terraform/OpenTofu plan and surface changes for human review
allowed-tools: Bash, Read
---

Run `tofu plan -out=tfplan.binary` in the current working directory, then
`tofu show -json tfplan.binary`, and produce a structured review covering:

1. Resources being created (list with type and name)
2. Resources being modified in-place (list changed attributes only)
3. Resources being destroyed (list with type, name, and reason)
4. Any changes to IAM roles, policies, or trust relationships — flag these explicitly
5. Any changes to security group rules or network ACLs — flag these explicitly
6. Data sources that will be re-read — confirm they are expected

Do not run apply. Do not suggest running apply. End with:
"Human review required before any apply. Confirm you have read every item above."
