---
title: "Event 3"
date: 2026-11-14
weight: 3
chapter: false
pre: " <b> 4.3. </b> "
---

## FPT x FCAJ : MASTERY CLOUD

- **Date:** November 14, 2026
- **Location:** AWS Vietnam Office, Bitexco Financial Tower, Ho Chi Minh City
- **Role:** Attendee (Nguyễn Hồng Gia Thiên - MSSV: `2605700265`)

### Technical Highlights from the Slides
1. **Multi-AZ Agent Stack:** The speaker walked through a diagram placing `Amazon ECS` (`Strands Agent`) behind an `ALB` and `NAT Gateway` across two Availability Zones, backed by `Amazon ECR`, `Amazon Bedrock`, `DynamoDB`, and `CloudWatch`. Putting `AWS IAM`, `AWS Secrets Manager`, `Cost Explorer`, and `AWS Budgets` on the right side of the same diagram showed clearly how security and billing checks should sit next to the workload from day one.
2. **5-Step Agent Authorization:** The session also broke down AI agent security into two separate gates: **Inbound Auth** (verifying caller `JWT` or `IAM` credentials before hitting the agent) and **Outbound Auth** (restricting which external tools or API gateways the agent can call). That mental model matched closely with the least-privilege policy verification work I had been exploring in **Spec2IAM** and RBAC isolation in **UMTJudge**.

### Check-in & Event Proof Photos

#### 1. Personal Check-in at AWS Vietnam Office (Bitexco Financial Tower)
![Personal check-in at FPT x FCAJ : MASTERY CLOUD on Nov 14, 2026](/images/4-EventParticipated/event3-checkin.jpg)

#### 2. Multi-AZ AWS Architecture & Cost Governance Session
![AWS Architecture diagram presented at FPT x FCAJ : MASTERY CLOUD](/images/4-EventParticipated/event3-aws-architecture.jpg)

#### 3. Agent Authentication Model (Inbound Auth & Outbound Auth)
![The universal 5-step skeleton for Inbound and Outbound Auth presented at FPT x FCAJ : MASTERY CLOUD](/images/4-EventParticipated/event3-agent-auth.jpg)
