---
title: "Observability, Testing & Cost"
date: 2026-12-15
weight: 5
chapter: false
pre: " <b> 5.5. </b> "
---

## 1. Centralized Logging, Alarms & Self-Healing Verification

### Amazon CloudWatch Logs (/umtjudge/prod/app, 14-Day Retention)
Every 5 minutes, /usr/local/bin/umtjudge-cw-ship.sh probes /api/ping, collects memory/disk/load telemetry + recent container logs, and ships them using EC2's **write-only** logs:PutLogEvents permission (verified: logs:GetLogEvents returns AccessDeniedException, preventing host-side audit tampering):

![CloudWatch Log Group /umtjudge/prod/app Live Log Events](/images/5-Workshop/06-cloudwatch-logs.png)

### Amazon CloudWatch Alarms (HighCPU & StatusCheckFailed) -> Amazon SNS
Both alarms actively evaluate EC2 metrics and notify **Amazon SNS (umtjudge-prod-alerts)** upon breach:

![Amazon CloudWatch Alarms in OK State](/images/5-Workshop/07-cloudwatch-alarms.png)

![Amazon SNS Topic umtjudge-prod-alerts](/images/5-Workshop/08-sns-topic.png)

## 2. Automated E2E Testing & Load Validation (19/19 PASS)

| Test Category | Verified Result on Live AWS Production |
|---|---|
| **HTTPS & Edge Delivery** | Caddy Auto-SSL (51ms) & CloudFront HTTP/3 (182ms), 200 OK TLS 1.3 |
| **C++17 Sandbox Judge (g++ 12.2.0)** | Custom Run 9ms, AC (100%) 506ms, WA 498ms, CE 510ms, TLE 4986ms |
| **Objective 1 - Heartbeat Reboot/Live-USB** | Server-side disconnect & reconnect detected in 33ms |
| **Objective 2 - IP Subnet Guard** | Unauthorized external IP blocked with HTTP 403 IP_NOT_ALLOWED (104ms) |
| **Objective 3 - Paste Burst, Blur & Plagiarism** | >150 chars / >15 lines paste burst (117ms) & window blur flagged live + 3-gram diff |
| **Objective 4 - 0s Exam Lock & Gate Closure** | Instant 0s lock (29ms) + submission gate returns HTTP 403 |
| **Concurrency Load Test (VN -> SG)** | 30 concurrent requests -> **100% success**, median latency **p50 = 198ms** |
| **Data Parity (Local / EC2 / S3)** | 35 users, 248 problems (225 with 1,475 real testcases / 2,969 files), 21 contests, 189+ submissions (198 total / 142 official on live dashboard) |

## 3. Live Production & Video Demo Proof

Verify live HTTPS and CloudFront health endpoints directly in 5 seconds:
```bash
curl -sI https://umtjudge.13-229-194-139.sslip.io | head -n 5
curl -s https://di62f176wx93d.cloudfront.net/api/ping
```

| Endpoint / Artifact | Link |
|---|---|
| **Live HTTPS Domain** | https://umtjudge.13-229-194-139.sslip.io |
| **Live CloudFront CDN** | https://di62f176wx93d.cloudfront.net |
| **Split-Screen Demo Video (04:22, 14 scenarios)** | [Demo_UMTJudge_AWS_Full_5p.mp4](/videos/Demo_UMTJudge_AWS_Full_5p.mp4) (1604x720, 25 fps, H.264, 12.15 MB) |

### Full Live AWS Production Demo Video (04:22, 14 Scenarios)

<video controls preload="metadata" playsinline poster="https://thiennguyenhonggia-umt.github.io/umtjudge-fcaj-workshop/images/5-Workshop/demo-01-cdn-https-login.png" style="width:100%;max-width:960px;border-radius:8px;box-shadow:0 8px 24px rgba(0,0,0,0.2);background:#000;">
  <source src="https://thiennguyenhonggia-umt.github.io/umtjudge-fcaj-workshop/videos/Demo_UMTJudge_AWS_Full_5p.mp4" type="video/mp4">
  Your browser does not support inline HTML5 video. <a href="https://thiennguyenhonggia-umt.github.io/umtjudge-fcaj-workshop/videos/Demo_UMTJudge_AWS_Full_5p.mp4">Download the MP4 demo video directly</a>.
</video>

### Live Production Screenshots (Captured Directly from AWS CloudFront & EC2)
#### 1. Live Student Login via Amazon CloudFront CDN (di62f176wx93d.cloudfront.net, 219ms)
![Live Student Login via Amazon CloudFront CDN](/images/5-Workshop/demo-01-cdn-https-login.png)

#### 2. Live Problem Manager - Real .inp / .out Content for test01 (PS6_TL_1 on AWS EBS & S3)
![Live AWS Testcase INP and OUT Modal](/images/5-Workshop/demo-02-testcase-inp-out.png)

#### 3. Live C++17 Grading on AWS Sandbox (ACCEPTED 100/100, 12/12 Tests, 83ms Runtime)
![Live C++17 Sandbox Grading ACCEPTED 100/100 on AWS](/images/5-Workshop/demo-03-cpp17-judge-live.png)

#### 4. Objective 1 - Live Monitor Detecting Student Disconnect via Server-Side Heartbeat (Active: 0, Attention Tab)
![Server-Side Heartbeat Disconnect Detection on AWS Live Monitor](/images/5-Workshop/demo-07-heartbeat-reboot.png)

#### 5. Objective 3A - Red Alert Border & Paste Burst Badge Triggered Live on Proctor Monitor (>15 lines)
![Paste Burst Alert on Proctor Live Monitor](/images/5-Workshop/demo-08-paste-burst-alert.png)

#### 6. Objective 3B - In-App Window Blur Warning Modal on Student Screen (2 / 3 Signals)
![Student Window Blur Warning Modal 2 of 3](/images/5-Workshop/demo-04-anticheat-tab-paste.png)

#### 7. Objective 4 - Room Locked, Submission Gate Closed (Cổng: KHÓA), and Unlock Rescue Banner (Cứu hộ 1)
![Room Locked Gate Closed and Unlock Rescue Banner](/images/5-Workshop/demo-05-gate403-unlock.png)

#### 8. Live Production Exam Analytics Dashboard (142 Official / 198 Total Submissions, 3D Isometric Charts)
![Live Production Statistics Dashboard and 3D Score Charts](/images/5-Workshop/demo-06-3d-stats-halloffame.png)

## 4. Cost Estimation & Optimization (ap-southeast-1 Singapore)

### Actual AWS Billing & Free Tier Console Verification (Dec 16, 2026)
On Account 049986643022, AWS Billing shows a month-to-date net balance of USD 0.00 across 21 active services (with a forecasted month total of USD 6.56). In the ap-southeast-1 bill breakdown, unit charges match the estimate: t3.small at $0.0264/hr (3 hrs = USD 0.08) and EBS gp3 at $0.096/GB-mo (0.121 GB-Month = USD 0.01, USD 0.00 net after credit/Free Tier offset), while CloudFront, CloudWatch, SNS, VPC, S3, ECR, and CloudFormation all show USD 0.00 net. Under AWS Free Tier Usage, **0 of 16** active service offers have reached usage limits (Amazon SNS 1.10% current / 2.13% forecasted, CloudWatch Alarms 0.15%, KMS 0.10%).

![AWS Billing Dashboard Home - Account 049986643022](/images/5-Workshop/11-aws-billing-home.png)

![AWS Bills Charges by Service - Singapore t3.small & EBS gp3](/images/5-Workshop/12-aws-bills-breakdown.png)

![AWS Free Tier Usage Summary - 0 of 16 Limits Exceeded](/images/5-Workshop/13-aws-freetier-usage.png)

| AWS Service | Resource Specification | Unit Rate | Est. Monthly Cost (24/7) |
|---|---|---|---:|
| **Amazon EC2** | t3.small (2 vCPU, 2 GB RAM, 730 hrs/mo) | ~$0.0264 / hr | **$19.27** |
| **Amazon EBS** | gp3 30 GB (3,000 IOPS, 125 MB/s) | $0.096 / GB-mo | **$2.88** |
| **Elastic IP (Public IPv4)** | 1 attached IPv4 (730 hrs/mo) | $0.005 / hr | **$3.65** |
| **Amazon S3** | ~0.20 GB (2,972 objects, 30d lifecycle) | $0.025 / GB-mo | **$0.01** |
| **Amazon ECR** | < 1 GB (Keep 5 images lifecycle) | $0.10 / GB-mo | **$0.10** |
| **Amazon CloudFront** | PriceClass_200 (Always Free Tier: 1 TB + 10M req) | $0.00 | **$0.00** |
| **CloudWatch + SNS + SSM + IAM + CloudFormation + Shield Std** | 1 Log Group (14d), 2 Alarms, 1 SNS Topic, 2 SSM Params | $0.00 (Free Tier) | **$0.00** |
| **Total (24/7 On-Demand)** | | | **~$25.91 / month** |

### Active & Planned Cost Optimization Controls
Using a burstable t3.small paired with 30 GB EBS gp3 avoids over-provisioning fixed instances like m5.large ($70+/mo) while providing 33x higher baseline IOPS than gp2 for ~20% lower cost. Automated lifecycle policies expire old S3 backups after 30 days (14 days for noncurrent versions), retain only the 5 latest ECR images, and drop CloudWatch Logs after 14 days. Beyond 24/7 operation, stopping EC2 outside scheduled class/exam hours (~80 hrs/month via EventBridge Scheduler) brings compute down to **~$2.11/mo** and total monthly cost to **~$8.75/month**, while switching to ARM64 Graviton (t4g.small) saves another ~20% alongside free **AWS Budgets** alerts ($15 / $25 / $30) routed to umtjudge-prod-alerts.

### Lifecycle Cost Control Proof (ExpireOldBackupsAfter30Days)
![Amazon S3 30-Day Lifecycle Cost Control](/images/5-Workshop/20-s3-lifecycle-rule.png)
