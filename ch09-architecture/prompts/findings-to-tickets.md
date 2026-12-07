<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

I'm giving you the findings array from our Well-Architected review session.
Convert it into a prioritized ticket backlog using this process:

1. Score each finding: risk_score = impact(1-5) × likelihood(1-5) × exposure(1-3)
   - impact: how bad is the worst-case outcome (1=cosmetic, 5=data loss or outage)
   - likelihood: how likely is the failure path to be triggered (1=theoretical, 5=active risk)
   - exposure: 1=already mitigated elsewhere, 2=partial controls, 3=fully open

2. Group findings with the same root cause or fix pattern into a single ticket.
   Do not create separate tickets for the same pattern on multiple resources.

3. Split tickets into two categories:
   - QUICK_WIN: fixable in a single Terraform PR, no architectural change, effort < 4 hours
   - ROADMAP: requires architectural decision, cross-team coordination, or multi-sprint effort

4. Output a JSON array. For each ticket:
{
  "title": "short imperative title",
  "category": "QUICK_WIN|ROADMAP",
  "severity": "CRITICAL|HIGH|MEDIUM|LOW",
  "risk_score": <integer>,
  "pillar": "Reliability|Security|Cost|Performance|Operations",
  "affected_resources": ["file:resource", ...],
  "recommended_fix": "specific Terraform change or architectural decision",
  "effort_estimate": "e.g., 2 hours, 1 sprint",
  "acceptance_criteria": ["testable criterion 1", "testable criterion 2"]
}

Sort by risk_score descending. Cap output at 15 tickets total.
