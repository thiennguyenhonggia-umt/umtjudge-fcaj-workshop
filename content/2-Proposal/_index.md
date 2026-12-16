---
title: "Proposal"
date: 2026-11-09
weight: 2
chapter: false
pre: " <b> 2. </b> "
---

## UMTJudge - Real-Time Exam Forensics & C++17 Sandbox Judge on AWS

## 1. Executive Summary

**UMTJudge** is an online programming assessment and live exam forensics platform hosted on **Amazon Web Services (ap-southeast-1 Singapore)**. Provisioned with **AWS CloudFormation**, the system combines **12 AWS services (14 managed resources)** for automated C++17 compilation and grading (GNU g++ 12.2.0), WebSocket-based proctoring, anti-cheat detection across four objectives, TLS 1.3 encryption, and encrypted off-host backups at **~$25.91/month** (dropping to **~$8.75/month** when scheduled only for class and exam hours).

## 2. Problem Statement & Proposed Solution

### Problems in Existing Lab Exams
1. Host-based exam clients can be bypassed when examinees reboot lab machines into Live-USB systems or temporarily drop local network access.
2. Without server-side IP subnet filtering, students can switch from lab LAN/Wi-Fi to personal 4G/5G hotspots mid-exam to look up AI tools or external chats.
3. Traditional online judges only check final outputs, missing large clipboard pastes (> 15 lines / > 150 chars), repeated window focus loss, or code copied between seats.
4. Collecting submissions across lab computers by hand takes up to 90 minutes per exam shift, while local one-off setups lack HTTPS, off-host backups, centralized logs, and repeatable deployment.

### Proposed Solution
UMTJudge moves exam monitoring from post-mortem workstation checks to server-side network telemetry paired with a **C++17 Sandbox Judge**:
- Server-side WebSocket heartbeat telemetry (33ms) detects unexpected disconnects, reboots, and Live-USB attempts directly from the backend.
- IP Subnet Guard middleware filters exam API traffic on the server and blocks unauthorized external IPs immediately with HTTP 403 IP_NOT_ALLOWED.
- Real-time paste burst (> 15 lines / > 150 chars) and window blur alerts surface directly on the Proctor Live Monitor, backed by side-by-side 3-gram Jaccard plagiarism diffing.
- Proctors can lock every seat in the room in 0 seconds (29ms broadcast) and close the submission gate (HTTP 403) instead of collecting files manually for 90 minutes.

## 3. Solution Architecture

![UMTJudge AWS Cloud Production Architecture](/images/2-Proposal/architecture.png)

*Download editable diagram:* [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) | *Download CloudFormation IaC:* [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml)

### 12 Live AWS Services Used
| # | AWS Service | Role in UMTJudge (ap-southeast-1) |
|---:|---|---|
| 1 | **AWS Shield Standard** | Always-on L3/L4 DDoS mitigation on CloudFront edge. |
| 2 | **Amazon CloudFront** | Global HTTPS CDN (HTTP/2 & HTTP/3, PriceClass_200, redirect-to-https, dynamic API/WSS forwarding). |
| 3 | **Amazon VPC & Elastic IP** | Network isolation and static IPv4 (13.229.194.139). |
| 4 | **VPC Security Group** | Stateful ENI firewall controlling ports 22, 80, 443, 4000. |
| 5 | **Amazon EC2 (t3.small)** | Ubuntu 24.04 LTS Docker host running caddy:2-alpine + umtjudge-app (Node 22, Express 5, React 19, Socket.IO, g++ 12.2.0). |
| 6 | **Amazon EBS (gp3 30 GB)** | AES-256 encrypted persistent block storage (3,000 IOPS, DeleteOnTermination: false) for SQLite WAL & 2,969 testcase files. |
| 7 | **AWS IAM** | Least-privilege EC2 Instance Profile (umtjudge-prod-ec2-role, IMDSv2 - zero static credentials). |
| 8 | **AWS Systems Manager (SSM)** | Parameter Store (/umtjudge/prod/backup-bucket, /public-ip) and Dynamic Ubuntu 24.04 AMI lookup. |
| 9 | **Amazon S3** | Versioned, AES-256 encrypted off-host backups (Block Public Access 4/4, Retain, 30-day lifecycle). |
| 10 | **Amazon ECR** | Private Docker registry (umtjudge-app:1.9.0, ScanOnPush: true, keep last 5 images). |
| 11 | **Amazon CloudWatch** | Centralized logs /umtjudge/prod/app (14-day retention) + Alarms (HighCPU, StatusCheckFailed). |
| 12 | **Amazon SNS & CloudFormation** | Incident alerts topic (umtjudge-prod-alerts) + Infrastructure as Code (umtjudge-prod - 14 resources). |

## 4. Implementation Roadmap & Timeline
1. Weeks 1-4 (Cloud Foundations & Storage): set up IAM least-privilege roles, VPC/SG rules, encrypted EBS gp3 storage, and versioned S3 backups.
2. Weeks 5-8 (Containers, IaC & Edge Delivery): package multi-stage Docker images to ECR, provision umtjudge-prod with CloudFormation, attach CloudFront CDN and Caddy Auto-SSL, and wire CloudWatch/SNS/SSM.
3. Weeks 9-12 (Data Parity, Validation & Operations): sync 225 problems / 1,475 testcases across local, EC2, and S3, pass 19/19 E2E checks, run 30x concurrency tests, and complete the Well-Architected review and Workshop write-up.

## 5. Budget & Cost Estimation (ap-southeast-1 Singapore)

Estimated using official on-demand rates on the [AWS Pricing Calculator](https://calculator.aws/):

| AWS Service | Specification / Usage | Unit Rate | Est. Monthly Cost (24/7) |
|---|---|---|---:|
| **Amazon EC2** | t3.small (2 vCPU, 2 GB RAM, 730 hrs/mo) | ~$0.0264 / hr | **$19.27** |
| **Amazon EBS** | gp3 30 GB (3,000 IOPS, 125 MB/s) | $0.096 / GB-mo | **$2.88** |
| **Elastic IP (Public IPv4)** | 1 attached IPv4 (730 hrs/mo) | $0.005 / hr | **$3.65** |
| **Amazon S3** | ~0.20 GB (2,972 objects, 30d lifecycle) | $0.025 / GB-mo | **$0.01** |
| **Amazon ECR** | < 1 GB (Keep 5 images lifecycle) | $0.10 / GB-mo | **$0.10** |
| **Amazon CloudFront** | PriceClass_200 (Always Free Tier: 1 TB + 10M req) | $0.00 | **$0.00** |
| **CloudWatch + SNS + SSM + IAM + CloudFormation + Shield Std** | 1 Log Group (14d), 2 Alarms, 1 SNS Topic, 2 SSM Params | $0.00 (Free Tier) | **$0.00** |
| **Total (24/7 On-Demand)** | | | **~$25.91 / month** |

### Cost Optimization Strategy (60-75% Savings)
Running EC2 only during scheduled classes and exams (~80 hours/month via EventBridge Scheduler) cuts compute spend from $19.27 to **~$2.11/month** (lowering total system cost to **~$8.75/month**). Moving from x86 t3.small to ARM64 Graviton t4g.small (~$0.0211/hr) trims compute cost by another ~20%, and free **AWS Budgets** alerts ($15 / $25 / $30) route threshold warnings directly to SNS umtjudge-prod-alerts.

### Actual AWS Billing Console Evidence (Account 049986643022, Dec 16, 2026)
Billing checks on Account 049986643022 show a month-to-date net balance of USD 0.00 after Free Tier / Credits (with a forecasted month total of USD 6.56). Looking at the ap-southeast-1 bill breakdown, unit charges match the estimate exactly: t3.small at $0.0264/hr (3 hrs = USD 0.08) and EBS gp3 at $0.096/GB-month (0.121 GB-month = USD 0.01), while CloudFront, S3, ECR, CloudWatch, SNS, VPC, and CloudFormation all show USD 0.00 net.

![AWS Billing Dashboard Home - Account 049986643022](/images/2-Proposal/11-aws-billing-home.png)

![AWS Bills Charges by Service - Singapore t3.small & EBS gp3](/images/2-Proposal/12-aws-bills-breakdown.png)

## 6. Risk Assessment & Mitigation
| Risk | Impact | Likelihood | Mitigation Strategy |
|---|---|---|---|
| SQLite corruption during live backup | High | Medium | Daily 02:00 UTC cron uses atomic WAL-safe better-sqlite3 .backup() before S3 upload (--sse AES256). |
| Container hang during exam | High | Low | Docker restart: unless-stopped + 5-min /api/ping Health Watchdog auto-restarts containers (RTO <= 5 min). |
| Single-AZ EC2 failure | High | Low | EBS DeleteOnTermination: false + S3 Multi-AZ versioned backups + CloudFormation rebuild (RTO ~15 min). |
| Unauthorized SSH or direct port 4000 access | Medium | Medium | Key-only SSH (.pem); next security improvements replace :22 with SSM Session Manager and restrict Origin to CloudFront HTTPS :443 + Managed Prefix List. |

## 7. Expected & Verified Outcomes
- Automated test suite passed 19/19 checks (100%) over live AWS HTTPS and CloudFront (C++17 AC 506ms, Custom Run 9ms, and all 4 anti-cheat objectives verified).
- Under 30x concurrent requests from Vietnam to Singapore, production achieved 100% success with p50 = 198ms.
- Local SQLite, EC2 EBS, and Amazon S3 match 100% across 225/248 problems and 1,475 non-empty testcases.
