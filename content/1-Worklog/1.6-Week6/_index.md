---
title: "Week 6: Infrastructure as Code with AWS CloudFormation"
date: 2026-11-17
weight: 6
chapter: false
pre: " <b> 1.6. </b> "
---

## Week 6 Objectives
- Codify all 14 AWS resources across 12 services inside parameterized `deploy/aws/cloudformation-ec2.yaml`.
- Eliminate hardcoded AMI IDs by resolving Ubuntu 24.04 LTS dynamically from AWS SSM Public Parameters.
- Debug real CloudFormation validation constraints and achieve clean `UPDATE_COMPLETE` status.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>17/11/2026 | Draft parameterized CloudFormation template (`KeyName`, `InstanceType`, `VolumeSizeGB`, `SSHAllowedCidr`) | Template supports instant cross-region reuse |
| **Day 2**<br>18/11/2026 | Add Dynamic SSM Parameter `LatestUbuntu2404Ami` and least-privilege IAM Role + Instance Profile | Zero static credentials & zero stale AMIs |
| **Day 3**<br>19/11/2026 | Resolve CloudFormation SecurityGroup description apostrophe error (`Let's Encrypt` → `Lets Encrypt`) | Template passes `cfn validate-template` cleanly |
| **Day 4**<br>20/11/2026 | Deploy stack `umtjudge-prod`, verify Outputs (`PublicIP`, `CloudFrontHTTPSUrl`, `S3BackupBucket`, `ECRRepositoryUri`); build 1-click PowerShell script `deploy-to-ec2.ps1` (pipe bash via stdin, `--env-file` fix) | All 14 AWS resources created automatically; reproducible zero-touch deploy verified |

## Key Week 6 Notes & Outcomes
- Fixed the CloudFormation SecurityGroup description validation rejection caused by an apostrophe in `Let's Encrypt` (`Lets Encrypt`).
- Updated `deploy-to-ec2.ps1` to pass `--env-file` explicitly to Docker Compose and pipe Linux setup commands over stdin to avoid Windows CRLF mangling.

## References
- AWS CloudFormation User Guide - https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/Welcome.html
- Dynamic Ubuntu AMI Parameters - https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-public-parameters-ami.html

## Execution Evidence

![CloudFormation Stack umtjudge-prod Resources](/images/5-Workshop/01-cloudformation-stack.png)

![CloudFormation Stack Outputs](/images/5-Workshop/15-cloudformation-outputs.png)
