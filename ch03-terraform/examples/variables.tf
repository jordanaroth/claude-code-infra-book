# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

variable "vpc_config" {
  type = object({
    cidr_block           = string
    enable_dns_hostnames = optional(bool, true)
    enable_dns_support   = optional(bool, true)
    azs = map(object({
      public_cidr  = string
      private_cidr = string
    }))
  })

  validation {
    condition     = can(cidrhost(var.vpc_config.cidr_block, 0))
    error_message = "vpc_config.cidr_block must be valid CIDR notation (e.g., 10.0.0.0/16)."
  }

  validation {
    condition     = length(var.vpc_config.azs) >= 2
    error_message = "At least two availability zones required for HA."
  }

  description = "VPC configuration object. cidr_block required; dns settings default to enabled. azs maps AZ name to public/private CIDR pair."
}

variable "environment" {
  type        = string
  description = "Deployment environment. Used in required tags and resource naming."

  validation {
    condition     = contains(["prod", "staging", "dev", "sandbox"], var.environment)
    error_message = "environment must be one of: prod, staging, dev, sandbox."
  }
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Additional tags merged with the required set. Do not pass ManagedBy or Module — set by this module."
}
