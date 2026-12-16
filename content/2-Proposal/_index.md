---
title: "Proposal"
date: 2026-11-09
weight: 2
chapter: false
pre: " <b> 2. </b> "
---

## UMTJudge - Cloud-Native Real-Time Exam Forensics & C++17 Sandbox Judge on AWS

## 1. Executive Summary

**UMTJudge** is a cloud-native online programming assessment and live exam forensics platform engineered for university computer science examinations. Deployed reproducibly on **Amazon Web Services (`ap-southeast-1` Singapore)** via **AWS CloudFormation**, the platform integrates **12 AWS services (14 managed resources)** to deliver real-time C++17 code compilation and grading (`GNU g++ 12.2.0`), WebSocket-based live proctoring, automated anti-cheat forensics across four research objectives, end-to-end TLS 1.3 encryption, and atomic off-host encrypted backups - all operating at **~$25.91/month** (reducible to **~$8.75/month** with scheduled exam-hour operation).

## 2. Problem Statement & Proposed Solution

### Current Pain Points
1. **Reboot & Live-USB Bypass:** Host-based exam clients can be bypassed when examinees reboot lab machines into Live-USB environments or drop network connections temporarily.
2. **4G/5G External Network Cheating:** Without server-enforced IP subnet guards, students switch to personal hotspots to access external resources or AI assistants.
3. **Undetected Paste Bursts & Plagiarism:** Traditional judges only inspect final outputs and miss large clipboard pastes (`> 15 lines` / `> 150 chars`), repeated window blur events, or cross-student code copying.
4. **Manual Exam Collection & Fragile Infrastructure:** Manually collecting submissions across labs takes up to 90 minutes, while local single-machine setups lack HTTPS, off-host backups, centralized logs, and reproducible deployment.

### Proposed Solution
UMTJudge transitions exam security from *Post-mortem Host Forensics* to **Live Server-Side Network Forensics** paired with an automated **C++17 Sandbox Judge**:
- **Objective 1 - Server-Side Heartbeat:** Detects 100% of unexpected disconnects/reboots (`33ms` telemetry).
- **Objective 2 - IP Subnet Guard:** Immediately blocks unauthorized external IPs with `HTTP 403 IP_NOT_ALLOWED`.
- **Objective 3 - Live Paste, Window Blur & 3-Gram Plagiarism:** Flags abnormal clipboard bursts and tab switches in real time on the Proctor Live Monitor, plus side-by-side 3-gram Jaccard plagiarism diffing.
- **Objective 4 - Zero-Second (`0s`) Exam Lock & Gate Closure:** Cuts submission collection from 90 minutes to `0 seconds` (`29ms` lock broadcast + `HTTP 403` submission gate).

## 3. Solution Architecture

![UMTJudge AWS Cloud Production Architecture](/images/2-Proposal/architecture.png)

*Download editable diagram:* [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) | *Download CloudFormation IaC:* [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml)

### 12 Live AWS Services Used
| # | AWS Service | Role in UMTJudge (`ap-southeast-1`) |
|---:|---|---|
| 1 | **AWS Shield Standard** | Always-on L3/L4 DDoS mitigation on CloudFront edge. |
| 2 | **Amazon CloudFront** | Global HTTPS CDN (`HTTP/2 & HTTP/3`, `PriceClass_200`, `redirect-to-https`, dynamic API/WSS forwarding). |
| 3 | **Amazon VPC & Elastic IP** | Network isolation and static IPv4 (`13.229.194.139`). |
| 4 | **VPC Security Group** | Stateful ENI firewall controlling ports `22, 80, 443, 4000`. |
| 5 | **Amazon EC2 (`t3.small`)** | Ubuntu 24.04 LTS Docker host running `caddy:2-alpine` + `umtjudge-app` (Node 22, Express 5, React 19, Socket.IO, `g++ 12.2.0`). |
| 6 | **Amazon EBS (`gp3` 30 GB)** | AES-256 encrypted persistent block storage (`3,000 IOPS`, `DeleteOnTermination: false`) for SQLite WAL & 2,969 testcase files. |
| 7 | **AWS IAM** | Least-privilege EC2 Instance Profile (`umtjudge-prod-ec2-role`, IMDSv2 - zero static credentials). |
| 8 | **AWS Systems Manager (SSM)** | Parameter Store (`/umtjudge/prod/backup-bucket`, `/public-ip`) and Dynamic Ubuntu 24.04 AMI lookup. |
| 9 | **Amazon S3** | Versioned, AES-256 encrypted off-host backups (`Block Public Access 4/4`, `Retain`, 30-day lifecycle). |
| 10 | **Amazon ECR** | Private Docker registry (`umtjudge-app:1.9.0`, `ScanOnPush: true`, keep last 5 images). |
| 11 | **Amazon CloudWatch** | Centralized logs `/umtjudge/prod/app` (14-day retention) + Alarms (`HighCPU`, `StatusCheckFailed`). |
| 12 | **Amazon SNS & CloudFormation** | Incident alerts topic (`umtjudge-prod-alerts`) + Declarative IaC (`umtjudge-prod` - 14 resources). |

## 4. Implementation Roadmap & Timeline
1. **Phase 1 (Weeks 1–4) - Cloud Foundations & Storage Design:** IAM least-privilege policies, VPC/SG rules, encrypted EBS `gp3`, versioned S3 backup bucket.
2. **Phase 2 (Weeks 5–8) - Containerization, IaC & Edge Delivery:** Multi-stage Docker + ECR, CloudFormation `umtjudge-prod`, CloudFront CDN, Caddy Auto-SSL, CloudWatch/SNS/SSM.
3. **Phase 3 (Weeks 9–12) - Data Parity, Anti-Cheat Validation & Operations:** Cross-platform testcase hydration (225 problems / 1,475 tests), 19/19 E2E verification, 30× load testing, Well-Architected review, live demo & Workshop documentation.

## 5. Budget & Cost Estimation (`ap-southeast-1` Singapore)

Estimated using official on-demand rates on the [AWS Pricing Calculator](https://calculator.aws/):

| AWS Service | Specification / Usage | Unit Rate | Est. Monthly Cost (24/7) |
|---|---|---|---:|
| **Amazon EC2** | `t3.small` (2 vCPU, 2 GB RAM, 730 hrs/mo) | ~$0.0264 / hr | **$19.27** |
| **Amazon EBS** | `gp3` 30 GB (3,000 IOPS, 125 MB/s) | $0.096 / GB-mo | **$2.88** |
| **Elastic IP (Public IPv4)** | 1 attached IPv4 (730 hrs/mo) | $0.005 / hr | **$3.65** |
| **Amazon S3** | ~0.20 GB (`2,972` objects, 30d lifecycle) | $0.025 / GB-mo | **$0.01** |
| **Amazon ECR** | < 1 GB (Keep 5 images lifecycle) | $0.10 / GB-mo | **$0.10** |
| **Amazon CloudFront** | `PriceClass_200` (Always Free Tier: 1 TB + 10M req) | $0.00 | **$0.00** |
| **CloudWatch + SNS + SSM + IAM + CloudFormation + Shield Std** | 1 Log Group (`14d`), 2 Alarms, 1 SNS Topic, 2 SSM Params | $0.00 (Free Tier) | **$0.00** |
| **Total (24/7 On-Demand)** | | | **~$25.91 / month** |

### Cost Optimization Strategy (60–75% Savings)
- **Scheduled Start/Stop (Lab/Exam Hours Only):** Running EC2 ~80 hrs/month (4h/day × 20 days) via EventBridge Scheduler cuts EC2 cost from `$19.27` to **`~$2.11/month`** (total system cost **`~$8.75/month`**).
- **AWS Graviton ARM64 (`t4g.small`):** ~20% cheaper compute (`~$0.0211/hr`) with better energy efficiency.
- **AWS Budgets:** Free budget alerts (`$15 / $25 / $30`) routed to SNS `umtjudge-prod-alerts`.

### Actual AWS Billing Console Evidence (Account `049986643022`, Dec 16, 2026)
- **Current Month-to-Date (MTD) Net Balance:** `(USD 0.00)` (offset by AWS Free Tier / Credits; **Forecasted month total:** `USD 6.56`).
- **Verified Region Rates (`ap-southeast-1` Singapore Bill Breakdown):** `t3.small` billed at `$0.0264 / hr` (`3 Hrs = USD 0.08`) and EBS `gp3` billed at `$0.096 / GB-month` (`0.121 GB-Month = USD 0.01`), total `USD 0.09` before credits. `CloudFront`, `S3`, `ECR`, `CloudWatch`, `SNS`, `VPC`, and `CloudFormation` all show `USD 0.00` net.

![AWS Billing Dashboard Home - Account 049986643022](/images/2-Proposal/11-aws-billing-home.png)

![AWS Bills Charges by Service - Singapore t3.small & EBS gp3](/images/2-Proposal/12-aws-bills-breakdown.png)

## 6. Risk Assessment & Mitigation
| Risk | Impact | Likelihood | Mitigation Strategy |
|---|---|---|---|
| SQLite corruption during live backup | High | Medium | Daily `02:00 UTC` cron uses atomic WAL-safe `better-sqlite3 .backup()` before S3 upload (`--sse AES256`). |
| Container hang during exam | High | Low | Docker `restart: unless-stopped` + 5-min `/api/ping` Health Watchdog auto-restarts containers (`RTO ≤ 5 min`). |
| Single-AZ EC2 failure | High | Low | `EBS DeleteOnTermination: false` + S3 Multi-AZ versioned backups + CloudFormation rebuild (`RTO ~15 min`). |
| Unauthorized SSH or direct port 4000 access | Medium | Medium | Key-only SSH (`.pem`); production hardening roadmap replaces `:22` with SSM Session Manager and restricts Origin to CloudFront HTTPS `:443` + Managed Prefix List. |

## 7. Expected & Verified Outcomes
- **19/19 automated E2E tests PASS (100%)** over live AWS HTTPS & CloudFront (`C++17 AC 506ms`, `Custom Run 9ms`, all 4 anti-cheat objectives verified).
- **30× concurrent VN→SG load test:** `100%` success rate with `p50 = 198ms`.
- **100% data parity** across Local, EC2 EBS, and Amazon S3 (`225/248` problems hydrated with `1,475` non-empty testcases).
