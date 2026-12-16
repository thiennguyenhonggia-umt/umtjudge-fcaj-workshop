---
title: "Week 11: Well-Architected Review, E2E Suite & Atomic Backups"
date: 2026-12-08
weight: 11
chapter: false
pre: " <b> 1.11. </b> "
---

## Week 11 Objectives
- Execute automated end-to-end tests and VN→SG concurrency benchmarks to prove Production reliability.
- Harden backup & self-healing automation (daily `02:00 UTC` WAL-safe `.backup()` + 5-min `/api/ping` watchdog).
- Conduct formal 6-pillar AWS Well-Architected review (quantifying RTO/RPO, scaling tiers, and cost optimization).

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>08/12/2026 | Run 19-case automated E2E suite against `https://umtjudge.13-229-194-139.sslip.io` & CloudFront CDN | `19/19 PASS (100%)` across all endpoints |
| **Day 2**<br>09/12/2026 | Execute 30× concurrent request stress test (VN → Singapore) measuring latency & error rate | `100%` success rate, median latency `p50 = 198ms` |
| **Day 3**<br>10/12/2026 | Verify daily `02:00 UTC` atomic `.backup()` cron + `--sse AES256` upload to S3 & 5-min watchdog cron | `3` valid `.db` snapshots verified in S3 `backups/` |
| **Day 4**<br>11/12/2026 | Quantify RTO/RPO matrix (`≤5 min` container / `~15 min` host rebuild) and Multi-AZ scale-out path; audit monthly cost (`~$25.91/mo` 24/7 vs `~$8.75/mo` scheduled) & compile 15 oral defense Q&As | Full Reliability & Performance Efficiency matrix completed; cost Optimization & Well-Architected report finalized |

## Key Week 11 Notes & Outcomes
- Achieved 19/19 PASS on the E2E suite (Custom Run `9ms`, AC `506ms`, WA `498ms`, CE `510ms`, TLE `4986ms`) and 30x concurrent load test (`p50 = 198ms`).
- Verified daily `02:00 UTC` `.backup()` SQLite snapshots exist cleanly in `s3://umtjudge-backups-049986643022-ap-southeast-1/backups/` alongside `/api/ping` 5-min watchdog.

## References
- AWS Well-Architected Framework - https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html
- AWS Well-Architected Cost Optimization Pillar - https://docs.aws.amazon.com/wellarchitected/latest/cost-optimization-pillar/welcome.html

## Execution Evidence

![Atomic SQLite Snapshots in Amazon S3](/images/5-Workshop/04-s3-backups.png)

![AWS Bills Singapore Cost Verification](/images/5-Workshop/12-aws-bills-breakdown.png)
