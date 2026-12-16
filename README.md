# UMTJudge - AWS First Cloud AI Journey Workshop & Internship Report

- **Student:** Nguyễn Hồng Gia Thiên
- **Student ID (MSSV):** `2605700265`
- **Email:** `thien.2605700265@st.umt.edu.vn`
- **University:** University of Management and Technology Ho Chi Minh City (UMT)
- **AWS Region & Stack:** ap-southeast-1 (Singapore) - CloudFormation Stack umtjudge-prod (14 managed resources across 12 AWS services)

---

## Live Links

- **Workshop Website (English):** https://thiennguyenhonggia-umt.github.io/umtjudge-fcaj-workshop/
- **Workshop Website (Tiếng Việt):** https://thiennguyenhonggia-umt.github.io/umtjudge-fcaj-workshop/vi/
- **Application Source Code (GitHub):** https://github.com/thiennguyenhonggia-umt/umtjudge-aws
- **Live AWS Production (HTTPS Caddy Auto-SSL + WSS):** https://umtjudge.13-229-194-139.sslip.io
- **Global Edge CDN (Amazon CloudFront HTTP/2 & HTTP/3 + AWS Shield Std):** https://di62f176wx93d.cloudfront.net

---

## Architecture Diagram

![UMTJudge AWS Production Architecture](static/images/5-Workshop/architecture.png)

### 12 AWS Services Deployed
`AWS Shield Standard`, `Amazon CloudFront`, `Amazon VPC & Elastic IP`, `VPC Security Group`, `Amazon EC2 (t3.small)`, `Amazon EBS (gp3 30 GB AES-256)`, `AWS IAM (IMDSv2 - Zero Static Keys)`, `AWS Systems Manager (Parameter Store & Dynamic AMI)`, `Amazon S3 (AES-256 Versioned Backups)`, `Amazon ECR (ScanOnPush)`, `Amazon CloudWatch (Logs & Alarms)`, `Amazon SNS`, and `AWS CloudFormation`.

---

## Report & Workshop Structure (Bilingual EN / VI)

1. **Personal Information:** Student profile & live project links
2. **Worklog (1-Worklog/):** 12 weekly technical worklogs with daily task tables and AWS references
3. **Proposal (2-Proposal/):** Problem statement, architecture, timeline, budget & cost estimation (~$25.91/mo 24/7 or ~$8.75/mo scheduled), risk matrix
4. **Blogs Posted (3-BlogsPosted/):** Published **Spec2IAM** Neuro-Symbolic AWS IAM compiler article on AWS Study Group ([Facebook post](https://www.facebook.com/share/p/1Dy41dSrWA/))
5. **Events (4-EventParticipated/):** FCAJ Community Day (31/10/2026), AWS Cloud & AI Day Watch Party HCMC (29/09/2026), and FCAJ x FPTU: Cloud Mastery 1 (14/11/2026) with 11 event photos
6. **Workshop (5-Workshop/):** Step-by-step CloudFormation, Docker/ECR, CloudFront/Caddy, S3 WAL backups, CloudWatch/SNS proofs (22 AWS Console screenshots + 8 live demo captures + inline 4m22s video), 19/19 E2E validation, cost optimization & clean-up guide
7. **Self-Evaluation (6-Self-evaluation/):** 8-criteria self-assessment
8. **Sharing & Feedback (7-Feedback/):** Internship reflections & program suggestions

---

## Local Preview (Hugo Extended `v0.172.3`)

```powershell
hugo server -D --minify
```

Then open `http://localhost:1313/` (English) or `http://localhost:1313/vi/` (Vietnamese).
