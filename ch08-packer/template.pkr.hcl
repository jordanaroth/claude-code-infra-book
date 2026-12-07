# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

packer {
  required_plugins {
    amazon = {
      version = ">= 1.3.0"
      source  = "github.com/hashicorp/amazon"
    }
  }
}

variable "aws_region" {
  type        = string
  description = "AWS region to build the AMI in"
  validation {
    condition     = can(regex("^[a-z]{2}-[a-z]+-[0-9]+$", var.aws_region))
    error_message = "aws_region must be a valid AWS region string, e.g. us-east-1"
  }
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type used for the Packer build"
  default     = "t3.medium"
  validation {
    condition     = contains(["t3.medium", "t3.large", "m5.large"], var.instance_type)
    error_message = "instance_type must be t3.medium, t3.large, or m5.large"
  }
}

variable "vpc_id" {
  type        = string
  description = "VPC ID in which the builder instance runs"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID for the builder instance — use a private subnet with NAT"
}

source "amazon-ebs" "base" {
  region        = var.aws_region
  instance_type = var.instance_type
  ssh_username  = "ec2-user"

  source_ami_filter {
    filters = {
      name                = "al2023-ami-*"
      virtualization-type = "hvm"
      root-device-type    = "ebs"
    }
    owners      = ["amazon"]
    most_recent = true
  }

  vpc_id    = var.vpc_id
  subnet_id = var.subnet_id

  ami_name        = "myapp-base-{{timestamp}}"
  ami_description = "Hardened base image for myapp, built by Packer"

  tags = {
    Name            = "myapp-base"
    managed_by      = "packer"
    source_template = "packer/base.pkr.hcl"
  }
}
