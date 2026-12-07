<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

Scaffold an OpenTofu module for a VPC with the following constraints:

Provider: hashicorp/aws ~> 5.40, OpenTofu >= 1.7
File layout: main.tf, variables.tf, outputs.tf, versions.tf — exactly these four files
Module directory: modules/network-vpc

What to build:
- aws_vpc with DNS hostnames and DNS support enabled
- aws_subnet for public and private tiers, variable number of AZs driven by a
  map variable keyed by AZ name
- aws_internet_gateway attached to the VPC
- aws_route_table and aws_route_table_association for each public subnet

Rules:
- for_each everywhere, not count
- Do not inline any attribute that has a dedicated resource type in aws ~> 5.40
- Do not invent arguments — use only arguments present in the aws 5.40 schema;
  if you are unsure about an argument, add a # VERIFY comment
- All variables: explicit type constraints, descriptions, validation blocks
  where the value set is bounded
- Required tags: { ManagedBy = "opentofu", Module = "network-vpc",
  Environment = var.environment }
- No comments explaining Terraform syntax — I know what for_each does
- Outputs: vpc_id, vpc_cidr_block, public_subnet_ids (map keyed by AZ),
  private_subnet_ids (map keyed by AZ)
