---
title: "Week 1: AWS Foundations, IAM & Billing Controls"
date: 2026-10-26
weight: 1
chapter: false
pre: " <b> 1.1. </b> "
---

## Week 1 Objectives
- Understand AWS Global Infrastructure and select ap-southeast-1 (Singapore) for minimal latency from Vietnam.
- Configure account security baseline: Root MFA, least-privilege IAM concepts, zero static keys policy.
- Check expected monthly costs using AWS Free Tier limits and AWS Pricing Calculator.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>26/10/2026 | Study AWS Regions, Availability Zones, Shared Responsibility Model & UMTJudge latency targets | Latency benchmark target defined (~35-50ms VN->SG) |
| **Day 2**<br>27/10/2026 | Enable MFA, review IAM Users vs Roles, and study EC2 Instance Profiles + IMDSv2 | Security rulebook: zero static AWS keys on server |
| **Day 3**<br>28/10/2026 | Audit UMTJudge workloads (Node 22 + Express 5 + React 19 + Socket.IO + g++12.2) & resource needs | Workload sizing spec: burstable 2 vCPU / 2 GB RAM |
| **Day 4**<br>29/10/2026 | Analyze Always Free Tier coverage across CloudFront, CloudWatch, SNS, SSM, IAM, CloudFormation, Shield | 7 of 12 planned AWS services mapped to $0/mo |
| **Day 5**<br>30/10/2026 | Build initial monthly budget model (~$25.91/mo 24/7 vs ~$8.75/mo scheduled) & review Week 1 notes | Initial cost sheet + Week 1 lab summary verified |

## Key Week 1 Notes & Outcomes
I picked ap-southeast-1 (Singapore) after checking ping latency from Vietnam against Tokyo and US regions. Going through the bill of materials early showed that 7 of the 12 services stay within Always Free Tier limits, so fixed 24/7 charges come mainly from the t3.small instance, 30 GB gp3 volume, and 1 Elastic IP (about $25.91/month).

## References
- AWS Global Infrastructure - https://aws.amazon.com/about-aws/global-infrastructure/
- IAM Best Practices - https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html
- AWS Pricing Calculator - https://calculator.aws/
