<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

Copy-and-Adapt:

I've renamed resources in my Terraform module. Below is a unified diff of the
address changes (old label -> new label, old path -> new module path).

Generate a moved.tf file containing one `moved` block for each address change.
Use this format:

moved {
  from = <old_full_address>
  to   = <new_full_address>
}

For module paths, the full address format is:
module.<module_name>.<resource_type>.<label>

Do not generate moved blocks for resources whose type changed — those require
import, and flag them separately.

[paste your diff here]
