---
title: "Worklog"
date: 2026-10-26
weight: 1
chapter: false
pre: " <b> 1. </b> "
---

## 12-Week Internship Worklog

This worklog documents my weekly learning progress, AWS hands-on labs, architecture iterations, production deployment, and testing milestones throughout the First Cloud AI Journey program for the **UMTJudge** project.

| Week | Duration | Main Focus | Key Outcomes |
|---|---|---|---|
| [Week 1](1.1-Week1/) | 26/10/2026 - 30/10/2026 | AWS Foundations, IAM & Billing Controls | Root MFA, least-privilege IAM, AWS Free Tier & Budget awareness |
| [Week 2](1.2-Week2/) | 31/10/2026 - 03/11/2026 | Amazon VPC, Subnets, Security Groups & Elastic IP | Network segmentation, stateful firewall rules, SSH key management |
| [Week 3](1.3-Week3/) | 04/11/2026 - 07/11/2026 | Amazon EC2, EBS `gp3` & Linux Administration | Ubuntu 24.04 LTS, `t3.small` right-sizing, 2 GB swap, encrypted `gp3` |
| [Week 4](1.4-Week4/) | 08/11/2026 - 12/11/2026 | Amazon S3, Lifecycle Rules & Encryption | SSE-S3 AES-256, Versioning, Block Public Access (4/4), 30-day lifecycle |
| [Week 5](1.5-Week5/) | 13/11/2026 - 16/11/2026 | Docker Multi-Stage Build & Amazon ECR | Containerizing Node 22 + GNU `g++ 12.2.0` + Caddy, ECR `ScanOnPush` |
| [Week 6](1.6-Week6/) | 17/11/2026 - 20/11/2026 | Infrastructure as Code with AWS CloudFormation | Parameterized `cloudformation-ec2.yaml` provisioning 14 AWS resources |
| [Week 7](1.7-Week7/) | 21/11/2026 - 24/11/2026 | Amazon CloudFront, AWS Shield Std & Caddy Auto-SSL | TLS 1.3 End-to-End, HTTP/2 & HTTP/3, dynamic API/WSS passthrough |
| [Week 8](1.8-Week8/) | 25/11/2026 - 29/11/2026 | Observability with CloudWatch Logs, Alarms, SNS & SSM | `/umtjudge/prod/app` logs, `HighCPU`/`StatusCheckFailed` alarms, Parameter Store |
| [Week 9](1.9-Week9/) | 30/11/2026 - 03/12/2026 | Database Migration & Cross-Platform Testcase Parity | Fixed Windows/Linux path normalization; synced 225 problems / 2,969 testcase files |
| [Week 10](1.10-Week10/) | 04/12/2026 - 07/12/2026 | Live Exam Forensics (4 Core Objectives) on AWS | Verified Heartbeat, IP Subnet Guard `403`, Paste/Tab alerts, 0s Lock & Gate `403` |
| [Week 11](1.11-Week11/) | 08/12/2026 - 11/12/2026 | Well-Architected Review, E2E Suite & Load Testing | Passed 19/19 E2E tests, 30× VN→SG load test (`p50=198ms`), WAL-safe S3 cron |
| [Week 12](1.12-Week12/) | 12/12/2026 - 16/12/2026 | Architecture Refinement, Demo Recording & Workshop | Final AWS4 XML diagram, 4m22s split-screen live demo, bilingual Workshop & submission |
