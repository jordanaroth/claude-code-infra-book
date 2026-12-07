# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

# locals.tf — baseline tag pattern
locals {
  required_tags = {
    project     = var.project           # e.g., "payments-api"
    env         = var.env               # dev | staging | production
    owner       = var.owner             # team or email
    managed_by  = "terraform"
    repo        = var.repo_url          # e.g., "github.com/org/infra"
    cost_center = var.cost_center       # for billing allocation
  }

  all_tags = merge(local.required_tags, var.additional_tags)
}
