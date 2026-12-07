<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

INCIDENT CONTEXT — [SERVICE NAME] — [DATE/TIME UTC]

SYMPTOM:
[One sentence. What metric or alert fired? What user impact?]
Example: HTTP 5xx rate on api-gateway spiked from 0.1% to 34% at 01:14 UTC.

TIMELINE:
[Ordered list of what changed. Deploy times, config pushes, upstream incidents.]
Example:
- 00:58 UTC: ECS service deploy completed (image tag: api-v2.4.1 → api-v2.4.2)
- 01:14 UTC: PagerDuty alert, 5xx rate 34%
- 01:18 UTC: ALB 504s appearing in logs alongside 502s
- 01:22 UTC: Rolled back attempted, currently evaluating

BLAST RADIUS:
[Which services, accounts, regions, and users are affected?]
Example: api-service in us-east-1 prod account. Affects all authenticated API calls.
eu-west-1 is unaffected. Batch jobs unaffected (different ECS cluster).

RULED OUT:
[What have you already eliminated? This is critical—without it, Claude will re-suggest them.]
Example:
- Not a database outage (RDS health check green, connection count normal)
- Not an upstream dependency (checked Stripe status page, all green)
- Not a DNS issue (nslookup resolves correctly from within the VPC)

SINGLE MOST-REPEATED ERROR LINE:
[Paste the exact log line, with timestamp stripped. One line only.]
Example: java.lang.NullPointerException: Cannot invoke method getId() on null object reference at com.example.api.AuthFilter.doFilter(AuthFilter.java:47)

QUESTION:
[What do you want Claude to do with this?]
