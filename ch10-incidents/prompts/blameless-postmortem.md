<!-- Extracted from *Claude Code for Infrastructure* by Jordan Roth.
     Adapt to your repo — do not copy blindly into production. -->

I need to write a blameless postmortem. I will give you a raw timeline 
of events. Produce a structured postmortem with these sections:

1. SUMMARY (2-3 sentences: what happened, how long, rough impact)
2. IMPACT (leave a [FILL IN] placeholder — I will calculate exact numbers)
3. TIMELINE (convert my raw notes to clean UTC timestamps, one event per line)
4. ROOT CAUSE (single technical sentence, no blame language)
5. CONTRIBUTING FACTORS (bullet list, each factor a systemic issue not a person)
6. WHAT WENT WELL (what detection and response worked correctly)
7. ACTION ITEMS (generate placeholder items — I will replace these with 
   real owners and tickets. Flag any item that is too vague to be actionable.)

Use blameless language throughout. Do not write "engineer X failed to" — 
write "the process did not include" or "the system did not prevent."

RAW TIMELINE:
00:51 - deployed payment-service v3.1.9, seemed fine
01:09 - pagerduty went off, high latency
01:14 - i checked cloudwatch, saw 5xx starting
01:18 - pinged the team on slack
01:22 - tried to read logs, confusing
01:31 - ran pg_stat_activity query per earlier debug, saw idle-in-transaction
01:44 - found the cause in new transaction code in AuthService.java:203
01:52 - fix deployed as v3.1.10, hotfix branch
02:08 - latency recovering
02:21 - all metrics nominal, incident resolved
02:35 - wrote this timeline

IMPACT (what I know): 
- ~72 minutes total (01:09 to 02:21)
- payment checkout degraded (not down)
- no transactions lost (queue handled retries)
- approximately [unknown] affected checkouts — need to pull from logs
