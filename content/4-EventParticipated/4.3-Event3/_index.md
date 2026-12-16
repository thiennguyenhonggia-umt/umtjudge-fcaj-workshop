---
title: "Event 3"
date: 2026-11-14
weight: 3
chapter: false
pre: " <b> 4.3. </b> "
---

## FCAJ x FPTU: Cloud Mastery 1 - AI in Enterprise

| Item | Details |
|---|---|
| **Date & Time** | Saturday morning, November 14, 2026 |
| **Location** | AWS Vietnam Office, 26th Floor, Bitexco Financial Tower, Ho Chi Minh City |
| **Organizers** | First Cloud AI Journey (FCAJ / AWS Study Group VN) in collaboration with FPT University |
| **Attendee** | Nguyễn Hồng Gia Thiên - MSSV: 2605700265 |

### Verified Sessions & Speakers

1. From Prototype to Production - Secure, Reliable, Scalable Enterprise AI on the Cloud (**Khang Duong**, FCAJ): covered why local AI prototypes break down in real environments, focusing on cost efficiency, security, and operational reliability on AWS.
2. From prototype to production - CASE STUDY (**Phuong Huyen**, AI Engineer Fresher, FPT Software): compared building one shared agent platform against teams duplicating infrastructure, walking through live data access, observability, security, and migrating onto **Amazon Bedrock AgentCore**.
3. The Core of Agent (**Khuong Huynh** & **Bao Nguyen**): detailed walkthrough of **Amazon Bedrock AgentCore** (AgentCore Memory, Inbound Auth & Outbound Auth / AgentCore Identity), a Multi-AZ AWS architecture pairing Amazon ECS / Fargate (Strands Agent) with ALB, NAT Gateway, Amazon ECR, Amazon Bedrock, DynamoDB, and CloudWatch, plus an IT Support Assistant demo (Trợ lý IT).
4. Extended group Q&A followed by an interactive AI In Enterprise Quiz on QUIZ.com.

### Technical Highlights from the Slides
In the Multi-AZ diagram presented during the session, AWS IAM, AWS Secrets Manager, AWS Cost Explorer, and AWS Budgets were placed right beside the compute tier rather than treated as an afterthought. That matched how I structured **UMTJudge** around a CloudFormation stack with explicit IAM Role boundaries and cost alerts from day one. Seeing the 5-step authorization model split **Inbound Auth** (checking JWT or IAM credentials before hitting the agent) from **Outbound Auth** (scoping downstream calls to tools and gateways) also connected closely with my **Spec2IAM** project on validating IAM policies before deployment.

### Check-in & Event Proof Photos

#### 1. Personal Check-in at AWS Vietnam Office (Bitexco Financial Tower)
![Personal check-in at FCAJ x FPTU: Cloud Mastery 1 on Nov 14, 2026](/images/4-EventParticipated/event3-checkin.jpg)

#### 2. Multi-AZ AWS Architecture & Cost Controls Slide
![AWS Architecture diagram presented at FCAJ x FPTU: Cloud Mastery 1](/images/4-EventParticipated/event3-aws-architecture.jpg)

#### 3. Agent Authentication Model (Inbound Auth & Outbound Auth)
![The universal 5-step skeleton for Inbound and Outbound Auth presented at FCAJ x FPTU: Cloud Mastery 1](/images/4-EventParticipated/event3-agent-auth.jpg)
