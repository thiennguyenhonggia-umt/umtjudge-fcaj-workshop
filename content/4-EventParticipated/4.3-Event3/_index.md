---
title: "Event 3"
date: 2026-11-14
weight: 3
chapter: false
pre: " <b> 4.3. </b> "
---

## FCAJ x FPTU: Cloud Mastery 1 - AI in Enterprise

- **Date & Time:** Saturday morning, November 14, 2026
- **Location:** AWS Vietnam Office, 26th Floor, Bitexco Financial Tower, Ho Chi Minh City
- **Organizers:** First Cloud AI Journey (FCAJ / AWS Study Group VN) in collaboration with FPT University
- **Attendee:** Nguyễn Hồng Gia Thiên - MSSV: `2605700265`

### Verified Sessions & Speakers

1. **Session 1 - `From Prototype to Production: Secure, Reliable, Scalable Enterprise AI on the Cloud`** (**Khang Duong**, FCAJ): Focused on why local AI prototypes fail in real deployments and how to manage cost efficiency, security, and reliability on AWS.
2. **Session 2 - `From prototype to production - CASE STUDY`** (**Phuong Huyen**, AI Engineer Fresher, FPT Software): Compared building one shared agent platform against every team reinventing the same setup, covering live data access, observability, security, and moving onto **Amazon Bedrock AgentCore**.
3. **Session 3 - `The Core of Agent`** (**Khuong Huynh** & **Bao Nguyen**): Deep dive into **Amazon Bedrock AgentCore** (AgentCore Memory, Inbound Auth & Outbound Auth / AgentCore Identity), a Multi-AZ AWS architecture pairing `Amazon ECS` / Fargate (`Strands Agent`) with `ALB`, `NAT Gateway`, `Amazon ECR`, `Amazon Bedrock`, `DynamoDB`, and `CloudWatch`, plus a live IT Support Assistant demo (`Trợ lý IT`).
4. **Closing Activity:** Extended group Q&A followed by an interactive `AI In Enterprise` Quiz on `QUIZ.com`.

### Technical Highlights from the Slides
1. **Production Architecture Context:** In the Multi-AZ diagram shown during the talk, `AWS IAM`, `AWS Secrets Manager`, `AWS Cost Explorer`, and `AWS Budgets` sat right next to the compute tier rather than as an afterthought. That matched how I organized **UMTJudge** around a CloudFormation stack with IAM Role boundaries and budget tracking from the start.
2. **Inbound Auth vs Outbound Auth:** Seeing the 5-step authorization flow split **Inbound Auth** (validating `JWT` or `IAM` credentials before hitting the agent) from **Outbound Auth** (scoped access when an agent calls downstream tools and gateways) tied directly into my work on **Spec2IAM** for checking IAM policy rules before deployment.

### Check-in & Event Proof Photos

#### 1. Personal Check-in at AWS Vietnam Office (Bitexco Financial Tower)
![Personal check-in at FCAJ x FPTU: Cloud Mastery 1 on Nov 14, 2026](/images/4-EventParticipated/event3-checkin.jpg)

#### 2. Multi-AZ AWS Architecture & Cost Governance Session
![AWS Architecture diagram presented at FCAJ x FPTU: Cloud Mastery 1](/images/4-EventParticipated/event3-aws-architecture.jpg)

#### 3. Agent Authentication Model (Inbound Auth & Outbound Auth)
![The universal 5-step skeleton for Inbound and Outbound Auth presented at FCAJ x FPTU: Cloud Mastery 1](/images/4-EventParticipated/event3-agent-auth.jpg)
