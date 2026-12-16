---
title: "Week 8: CloudWatch Logs, Alarms, SNS & SSM Parameter Store"
date: 2026-11-25
weight: 8
chapter: false
pre: " <b> 1.8. </b> "
---

## Week 8 Objectives
- Centralize operational telemetry in CloudWatch Logs (`/umtjudge/prod/app`, 14-day retention) with write-only IAM.
- Connect automated CloudWatch Alarms (`HighCPU > 80%`, `StatusCheckFailed > 0`) to Amazon SNS (`umtjudge-prod-alerts`).
- Centralize runtime parameters in AWS Systems Manager Parameter Store to eliminate hardcoded config.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>25/11/2026 | Create Log Group `/umtjudge/prod/app` (14-day retention) and log stream `ec2-i-014928a180ca1d165` | Centralized CloudWatch log retention configured |
| **Day 2**<br>26/11/2026 | Build `/usr/local/bin/umtjudge-cw-ship.sh` 5-min cron shipping ping, RAM, disk, load & Docker log tail | Verified `PutLogEvents` returns valid sequence token |
| **Day 3**<br>27/11/2026 | Verify least-privilege write-only audit protection (`GetLogEvents` returns `AccessDeniedException` from EC2) | EC2 cannot tamper with or erase historical logs |
| **Day 4**<br>28/11/2026 | Configure `umtjudge-prod-HighCPU` (>80% for 5m) and `umtjudge-prod-StatusCheckFailed` (>0 for 2m) → SNS | Both alarms active in `OK` state with SNS actions |
| **Day 5**<br>29/11/2026 | Bind `/umtjudge/prod/backup-bucket` & `/umtjudge/prod/public-ip` in SSM Parameter Store for cron dynamic lookup | Cron dynamically resolves bucket ARN via IAM + SSM |

## Key Week 8 Notes & Outcomes
- Tested EC2 IAM Role permissions directly from the instance and confirmed `logs:PutLogEvents` succeeds while `logs:GetLogEvents` fails with `AccessDeniedException` (tamper-resistant audit trail).
- Bound `/usr/local/bin/umtjudge-cw-ship.sh` and backup cron dynamically to SSM Parameter `/umtjudge/prod/backup-bucket`.

## References
- Amazon CloudWatch Logs - https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/WhatIsCloudWatchLogs.html
- Amazon CloudWatch Alarms - https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html
- AWS SSM Parameter Store - https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-parameter-store.html

## Execution Evidence

![CloudWatch Log Group /umtjudge/prod/app Events](/images/5-Workshop/06-cloudwatch-logs.png)

![CloudWatch Alarms in OK State](/images/5-Workshop/07-cloudwatch-alarms.png)

![AWS SSM Parameter Store Parameters](/images/5-Workshop/09-ssm-parameters.png)
