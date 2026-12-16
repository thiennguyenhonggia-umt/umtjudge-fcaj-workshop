---
title: "Prerequisites"
date: 2026-12-11
weight: 2
chapter: false
pre: " <b> 5.2. </b> "
---

## 1. Required AWS Account & Local Tools
- An active **AWS Account** with permissions to create CloudFormation stacks in **ap-southeast-1 (Singapore)**.
- An existing EC2 Key Pair created in ap-southeast-1 (e.g., umtjudge-key.pem).
- Local workstation with **OpenSSH (ssh, scp)**, **PowerShell 5.1+** (or Bash), **Git**, and **tar**.

## 2. Source Code Repository & Downloadable Attachments
The complete application source code alongside the CloudFormation and Docker files lives at https://github.com/thiennguyenhonggia-umt/umtjudge-aws:

```bash
git clone https://github.com/thiennguyenhonggia-umt/umtjudge-aws.git
cd umtjudge-aws
```

| File | Description |
|---|---|
| [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml) | AWS CloudFormation IaC template provisioning 14 AWS resources |
| [docker-compose.aws.yml](/attachments/docker-compose.aws.yml) | Production Docker Compose stack (umtjudge-app + Caddy Auto-SSL) |
| [deploy-to-ec2.ps1](/attachments/deploy-to-ec2.ps1) | Windows PowerShell deployment script syncing app, DB, and testcases |
| [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) | Editable Draw.io AWS4 architecture diagram source |

## 3. Create EC2 Key Pair (If Not Already Created)
1. Open the **Amazon EC2 Console** in region **ap-southeast-1 (Singapore)**.
2. Navigate to **Network & Security -> Key Pairs -> Create key pair**.
3. Name it umtjudge-key, select **RSA** and **.pem**, then download and store it securely (chmod 600 on Linux/macOS or restricted NTFS permissions on Windows).

### AWS Console Verification - EC2 Key Pair (umtjudge-key)
![EC2 Key Pair umtjudge-key in ap-southeast-1](/images/5-Workshop/14-ec2-keypair.png)
