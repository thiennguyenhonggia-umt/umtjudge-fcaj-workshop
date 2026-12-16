---
title: "Deploy Infrastructure (CloudFormation)"
date: 2026-12-12
weight: 3
chapter: false
pre: " <b> 5.3. </b> "
---

## Step 1: Launch the CloudFormation Stack (umtjudge-prod)

1. Open **AWS CloudFormation Console** in **ap-southeast-1 (Singapore)** -> **Create stack -> With new resources (standard)**.
2. Choose **Upload a template file** and upload [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml).
3. Configure the stack parameters as shown below:

| Parameter | Value |
|---|---|
| **Stack name** | umtjudge-prod |
| **KeyName** | umtjudge-key |
| **InstanceType** | t3.small |
| **VolumeSizeGB** | 30 |
| **SSHAllowedCidr** | 0.0.0.0/0 *(recommended to restrict to &lt;Your-IP&gt;/32 after setup)* |
| **LatestUbuntu2404Ami** | /aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id |

4. Check **"I acknowledge that AWS CloudFormation might create IAM resources with custom names"** and click **Submit**.

### AWS Console Verification - CloudFormation Stack (14 Managed Resources)
Wait ~3-5 minutes until status reaches **CREATE_COMPLETE / UPDATE_COMPLETE**. All 14 managed resources are provisioned automatically:

![CloudFormation Stack umtjudge-prod UPDATE_COMPLETE](/images/5-Workshop/01-cloudformation-stack.png)

![CloudFormation Stack umtjudge-prod Outputs](/images/5-Workshop/15-cloudformation-outputs.png)

## Step 2: Verify Least-Privilege IAM Role (Zero Static Credentials)

Open **IAM Console -> Roles -> umtjudge-prod-ec2-role**. Verify that inline policy UMTJudgeBackupAndObservabilityPolicy strictly scopes EC2 permissions to the exact S3 bucket ARN, CloudWatch Log Group /umtjudge/prod/app, SSM prefix /umtjudge/\*, and ECR repo umtjudge-app - with **zero static AWS keys** stored on the host:

![IAM Role umtjudge-prod-ec2-role Least Privilege Policy](/images/5-Workshop/10-iam-role.png)

## Step 3: Verify SSM Parameter Store Configuration

Open **AWS Systems Manager -> Parameter Store** (ap-southeast-1) and verify the two centrally managed parameters consumed dynamically by host automation scripts:
- /umtjudge/prod/backup-bucket -> umtjudge-backups-049986643022-ap-southeast-1
- /umtjudge/prod/public-ip -> 13.229.194.139

![AWS Systems Manager Parameter Store](/images/5-Workshop/09-ssm-parameters.png)

## Step 4: Verify EC2 Instance (t3.small), Elastic IP & Encrypted EBS gp3

Open **Amazon EC2 Console -> Instances** and confirm umtjudge-prod-ec2 (i-014928a180ca1d165) is **Running**, **3/3 status checks passed**, attached to Elastic IP 13.229.194.139, IAM Role umtjudge-prod-ec2-role, and 30 GB AES-256 encrypted EBS gp3 (DeleteOnTermination: false):

![EC2 Instance umtjudge-prod-ec2 Running with Elastic IP](/images/5-Workshop/02-ec2-instance.png)

## Step 5: Verify VPC Security Group Rules & Encrypted EBS gp3 (3,000 IOPS)

Confirm umtjudge-prod-sg (sg-01293f6e29e09e145) allows inbound TCP 22, 80, 443, 4000, and verify the 30 GiB gp3 root volume (vol-0ee42edf81552afe4) has AES-256 encryption enabled (aws/ebs) and 3000 IOPS:

![VPC Security Group umtjudge-prod-sg Inbound Rules](/images/5-Workshop/16-vpc-security-group.png)

![Amazon EBS gp3 30 GiB Encrypted Volume](/images/5-Workshop/17-ebs-gp3-encrypted.png)
