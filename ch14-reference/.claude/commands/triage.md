<!-- .claude/commands/triage.md -->
Pull the last 200 lines of logs for: $ARGUMENTS
Use: `kubectl logs --tail=200 $ARGUMENTS` or `aws logs get-log-events` as appropriate.

Then:
1. Identify the three most likely root causes, ranked by probability.
2. For each cause, give one kubectl or AWS CLI command that would confirm or rule it out.
3. Call out any OOMKilled, CrashLoopBackOff, throttling, or timeout signals by name.
4. Do not suggest a fix until you have listed the causes and confirmation commands.
