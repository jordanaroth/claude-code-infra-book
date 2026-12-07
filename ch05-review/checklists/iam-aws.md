<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

- IAM: wildcards on Action or Resource, iam:PassRole without conditions,
  sts:AssumeRole from broad principals, NotAction/NotResource inversions
- Public exposure: 0.0.0.0/0 SG rules traced through to actual reachability
- Secrets: hardcoded values, sensitive outputs not marked sensitive,
  default variable values that contain credentials
- State exposure: resources that will write secrets to state unencrypted
- Privilege escalation paths across resources in the same diff
