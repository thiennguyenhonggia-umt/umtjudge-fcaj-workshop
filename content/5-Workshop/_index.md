---
title: "Workshop"
date: 2026-12-10
weight: 5
chapter: false
pre: " <b> 5. </b> "
---

## Deploying UMTJudge: Cloud-Native Real-Time Exam Forensics & C++17 Sandbox Judge on AWS

#### Overview

In this hands-on workshop, you will build, deploy, observe, and validate **UMTJudge** - a production-grade online programming examination and live anti-cheat forensics platform running on **12 AWS services (14 CloudFormation-managed resources)** in `ap-southeast-1` (Singapore).

- **Live Production HTTPS (Caddy Auto-SSL + WSS):** https://umtjudge.13-229-194-139.sslip.io
- **Global Edge CDN (Amazon CloudFront HTTP/2 & HTTP/3):** https://di62f176wx93d.cloudfront.net
- **Architecture Source & IaC Templates:** [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) · [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml) · [docker-compose.aws.yml](/attachments/docker-compose.aws.yml) · [deploy-to-ec2.ps1](/attachments/deploy-to-ec2.ps1)

![UMTJudge AWS Cloud Production Architecture](/images/5-Workshop/architecture.png)

#### Workshop Contents
1. [Workshop Overview & Well-Architected Mapping](5.1-Workshop-overview/)
2. [Prerequisites & Attachments](5.2-Prerequisite/)
3. [Deploy 14 AWS Resources via CloudFormation](5.3-Deploy-Infrastructure/)
4. [Container Deployment, Amazon ECR, CloudFront CDN & S3 Backups](5.4-Deploy-App-and-CDN/)
5. [Observability, E2E Validation (19/19 PASS), Live Demo & Cost Optimization](5.5-Observability-Testing-and-Cost/)
6. [Clean Up AWS Resources](5.6-Cleanup/)
