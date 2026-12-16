---
title: "Clean Up Resources"
date: 2026-12-16
weight: 6
chapter: false
pre: " <b> 5.6. </b> "
---

## Clean Up AWS Resources

To avoid ongoing AWS charges after finishing evaluation or grading, follow these steps in order:

### Step 1: Delete the CloudFormation Stack (`umtjudge-prod`)
1. Open **AWS CloudFormation Console** in **`ap-southeast-1` (Singapore)**.
2. Select stack **`umtjudge-prod`** → click **Delete**.
3. This automatically terminates and removes:
 - Amazon EC2 instance (`i-014928a180ca1d165`), Elastic IP (`13.229.194.139`), and Security Group (`umtjudge-prod-sg`).
 - Amazon CloudFront distribution (`E25KKW7LMYN62D`).
 - Amazon ECR repository (`umtjudge-app`), CloudWatch Log Group & Alarms, SNS Topic, SSM Parameters, and IAM Role/Instance Profile.

![CloudFormation Stack umtjudge-prod Ready for Deletion](/images/5-Workshop/01-cloudformation-stack.png)

### Step 2: Delete Retained Storage Resources (Optional - Only If No Longer Needed)
Because **UMTJudge** protects exam data against accidental deletion, two storage resources are intentionally retained after stack deletion:
1. **Detached EBS Volume (`gp3` 30 GB, `DeleteOnTermination: false`):**
 - Go to **EC2 Console → Elastic Block Store → Volumes**, locate the `available` 30 GB volume, and click **Actions → Delete volume**.
2. **Amazon S3 Backup Bucket (`umtjudge-backups-049986643022-ap-southeast-1`, `DeletionPolicy: Retain`):**
 - Go to **Amazon S3 Console**, select the bucket, click **Empty** (confirm deleting all object versions), then click **Delete**.

### Step 3: Verify Zero Ongoing Charges
Open **AWS Billing and Cost Management → Bills** after 24 hours (same view as Section 5.5's `Bills` breakdown) to verify MTD net balance stays `(USD 0.00)` and no active compute, IPv4, or storage charges remain.

### Visual Reference for Retained Volumes, S3 Bucket & Final Billing Check
![EBS gp3 Volume to Delete After Evaluation](/images/5-Workshop/17-ebs-gp3-encrypted.png)

![Amazon S3 Backup Bucket to Empty and Delete](/images/5-Workshop/04-s3-backups.png)

![AWS Bills Verification Screen](/images/5-Workshop/12-aws-bills-breakdown.png)
