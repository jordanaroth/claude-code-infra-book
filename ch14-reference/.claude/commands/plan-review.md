<!-- .claude/commands/plan-review.md -->
Run `tofu plan -out=tfplan.binary 2>&1 | tee plan.txt` in the current working directory.

Then read plan.txt and do the following in order:
1. List every resource marked `forces-replacement: true`. Label this section DESTRUCTIVE.
2. List every resource that will be created or destroyed (not updated). Label this ADDITIONS/REMOVALS.
3. List every resource that will be updated in-place. Label this IN-PLACE UPDATES.
4. Flag any IAM, S3, RDS, or network resource in the DESTRUCTIVE section with a ⚠️.
5. Output a one-line summary: "<N> replacements, <M> additions, <P> in-place updates."

Do not suggest `tofu apply` under any circumstances.
Module or workspace context: $ARGUMENTS
