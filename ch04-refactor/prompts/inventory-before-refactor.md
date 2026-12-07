<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

Copy-and-Adapt:

I'm refactoring a legacy Terraform module. Below I've pasted:
1. The output of `terraform state list` (file: inventory.txt)
2. The full contents of every .tf file in the module root

Your task: produce a Markdown table with exactly these columns:
| State Address | Resource Type | Label | File | Depends On (from code) | Recreate Risk |

For "Depends On", list only direct references visible in HCL — other resource
attributes, data sources, locals. Do NOT infer from the graph dot output.

For "Recreate Risk", classify as:
- LOW: change to most arguments triggers update-in-place
- HIGH: resource type has known ForceNew arguments that are currently set
  (e.g., aws_db_instance.engine_version, aws_instance.ami)
- CRITICAL: resource is a stateful store (RDS, ElastiCache, EBS volume,
  S3 bucket with data) or has downstream hard dependencies

List the count of .tf files you actually read at the top of your response.
If you could not read a file, list it by name.
[paste inventory.txt contents]
[paste all .tf file contents]
