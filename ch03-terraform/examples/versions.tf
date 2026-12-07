# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

terraform {
  required_version = ">= 1.7.0"

  required_providers {
    aws = {
      source  = "registry.opentofu.org/hashicorp/aws"
      version = "~> 5.40"
    }
  }
}
