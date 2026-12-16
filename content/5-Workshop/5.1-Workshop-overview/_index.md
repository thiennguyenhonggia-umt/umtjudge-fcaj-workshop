---
title: "Workshop Overview"
date: 2026-12-10
weight: 1
chapter: false
pre: " <b> 5.1. </b> "
---

## 1. Architecture & Data Flows

![UMTJudge AWS Cloud Production Architecture](/images/5-Workshop/architecture.png)

### End-to-End Request & Control Flows
1. **CDN HTTPS Ingress:** Users (`Web / .EXE`) connect over `TLS 1.3` (`HTTP/2 & HTTP/3`) through **AWS Shield Standard** and **Amazon CloudFront** (`di62f176wx93d.cloudfront.net`) into **Amazon VPC** (`13.229.194.139`, Security Group `umtjudge-prod-sg`).
2. **Primary Domain HTTPS/WSS:** Users on `https://umtjudge.13-229-194-139.sslip.io` connect via port `443` to `caddy:2-alpine` (automatic Let's Encrypt TLS 1.3), proxying internally to `umtjudge-app:4000`.
3. **C++17 Sandbox Judge & Live Forensics:** Inside **Amazon EC2 (`t3.small`)**, `umtjudge-app` (Node 22 + Express 5 + React 19) enqueues C++17 submissions for `GNU g++ 12.2.0`, runs Socket.IO WSS live rooms + the 4-Objective Anti-Cheat Engine, and persists SQLite WAL + 2,969 testcase files to AES-256 encrypted **Amazon EBS `gp3`**.
4. **Zero-Static-Key Identity, Config, Registry & Backups:** EC2 assumes **AWS IAM Role (`umtjudge-prod-ec2-role`)** via IMDSv2 to read `/umtjudge/prod/backup-bucket` from **SSM Parameter Store**, push versioned container images (`1.9.0`) to **Amazon ECR**, and upload daily `02:00 UTC` atomic SQLite `.backup()` snapshots to versioned **Amazon S3** (`--sse AES256`).
5. **Observability & Incident Alerting:** A 5-minute cron ships live container health & logs (write-only IAM) to **Amazon CloudWatch Logs** (`/umtjudge/prod/app`, 14-day retention). **CloudWatch Alarms** (`HighCPU > 80%`, `StatusCheckFailed > 0`) trigger **Amazon SNS** (`umtjudge-prod-alerts`).
6. **Declarative IaC:** **AWS CloudFormation** (`umtjudge-prod`) creates and updates all 14 resources from a single template.

## 2. AWS Well-Architected Framework Alignment

| Pillar | Implementation in `umtjudge-prod` |
|---|---|
| **Operational Excellence** | CloudFormation IaC (`14` resources), 1-click `deploy-to-ec2.ps1`, ECR versioned tags (`Keep 5`), SSM Parameter Store, 5-min CloudWatch log shipping & `/api/ping` watchdog, automated 19/19 E2E verification. |
| **Security** | Zero static AWS keys (IAM Instance Profile + IMDSv2), least-privilege ARN scoping (write-only CloudWatch Logs), TLS 1.3 in-transit, AES-256 at-rest (EBS & S3), S3 Block Public Access (4/4), ECR `ScanOnPush`, AWS Shield Std, Argon2 RBAC, IP Subnet Guard (`403`), Hidden Testcase isolation. |
| **Reliability** | `EBS DeleteOnTermination: false`, `S3 DeletionPolicy: Retain` + Versioning (11 9's durability), atomic WAL-safe `.backup()` cron, Docker `restart: unless-stopped` + 5-min watchdog (`RTO ≤ 5 min` container / `~15 min` host, `RPO ≤ 24h` tunable to `≤ 15m`), Elastic IP. |
| **Performance Efficiency** | `ap-southeast-1` Singapore region, CloudFront `HTTP/2 & HTTP/3` (`p50 = 198ms` at 30× load), right-sized burstable `t3.small` + 2 GB Swap (`load 0.00`), `EBS gp3` `3,000 IOPS`, serialized judge queue (`C++17 AC 506ms`), clear Multi-AZ scale-out path (ALB + ASG + Redis + RDS Multi-AZ + SQS). |
| **Cost Optimization** | `~$25.91/month` 24/7 (7 of 12 AWS services in Always Free Tier), CloudFront `PriceClass_200`, S3 `30d` / ECR `Keep 5` / CW `14d` lifecycles, Scheduled Stop/Start reducing cost **60–75%** to `~$8.75/month`, Graviton `t4g.small` path & AWS Budgets. |
| **Sustainability** *(Checklist)* | Right-sized burstable compute (`31%` disk, `46%` RAM), automated data expiration eliminating zombie storage, CDN compression reducing cross-region transfer, multi-stage slim containers (`caddy:2-alpine` ~12 MB). |
