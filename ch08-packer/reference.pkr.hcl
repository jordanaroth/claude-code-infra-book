# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

# variables.pkr.hcl
variable "aws_region"    { default = "us-east-1" }
variable "instance_type" { default = "t3.micro" }
variable "ami_name"      { default = "golden-ubuntu-{{timestamp}}" }
variable "source_ami_filter" {
  type = object({ name = string, owners = list(string) })
  default = {
    name   = "ubuntu/images/hvm-ssd/ubuntu-22.04-amd64-server-*"
    owners = ["099720109477"]
  }
}

# build.pkr.hcl
packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = "~> 1"
    }
  }
}

source "amazon-ebs" "ubuntu" {
  region        = var.aws_region
  instance_type = var.instance_type
  ami_name      = var.ami_name
  ssh_username  = "ubuntu"

  source_ami_filter {
    filters = {
      name                = var.source_ami_filter.name
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }
    owners      = var.source_ami_filter.owners
    most_recent = true
  }

  tags = {
    Name       = var.ami_name
    managed_by = "packer"
    built_at   = "{{timestamp}}"
  }
}

build {
  sources = ["source.amazon-ebs.ubuntu"]

  provisioner "shell" {
    inline = [
      "sudo apt-get update -y",
      "sudo apt-get install -y awscli jq unzip",
    ]
  }

  provisioner "ansible" {
    playbook_file = "./ansible/site.yml"
    extra_arguments = ["--extra-vars", "env=prod"]
  }

  post-processor "manifest" {
    output     = "manifest.json"
    strip_path = true
  }
}
