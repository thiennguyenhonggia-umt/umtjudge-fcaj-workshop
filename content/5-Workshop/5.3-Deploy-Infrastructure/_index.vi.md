---
title: "Triển khai Hạ tầng (CloudFormation)"
date: 2026-12-12
weight: 3
chapter: false
pre: " <b> 5.3. </b> "
---

## Bước 1: Khởi tạo Stack CloudFormation (umtjudge-prod)

1. Mở **AWS CloudFormation Console** tại vùng **ap-southeast-1 (Singapore)** -> **Create stack -> With new resources (standard)**.
2. Chọn **Upload a template file** và tải lên tệp [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml).
3. Điền các tham số triển khai theo bảng dưới đây:

| Tham số | Giá trị |
|---|---|
| **Stack name** | umtjudge-prod |
| **KeyName** | umtjudge-key |
| **InstanceType** | t3.small |
| **VolumeSizeGB** | 30 |
| **SSHAllowedCidr** | 0.0.0.0/0 *(khuyến nghị giới hạn về &lt;IP-của-bạn&gt;/32 sau khi cài xong)* |
| **LatestUbuntu2404Ami** | /aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id |

4. Tích xác nhận **"I acknowledge that AWS CloudFormation might create IAM resources with custom names"** và nhấn **Submit**.

### Ảnh chụp AWS Console - CloudFormation Stack (14 Tài nguyên AWS)
Chờ ~3-5 phút đến khi trạng thái đạt **CREATE_COMPLETE / UPDATE_COMPLETE**. Toàn bộ 14 tài nguyên được tạo tự động:

![CloudFormation Stack umtjudge-prod UPDATE_COMPLETE](/images/5-Workshop/01-cloudformation-stack.png)

![CloudFormation Stack umtjudge-prod Outputs](/images/5-Workshop/15-cloudformation-outputs.png)

## Bước 2: Kiểm chứng IAM Role Quyền Tối Thiểu (Zero Static Keys)

Mở **IAM Console -> Roles -> umtjudge-prod-ec2-role**. Xác nhận chính sách UMTJudgeBackupAndObservabilityPolicy chỉ cấp đúng quyền tới ARN của S3 backup bucket, CloudWatch Log Group /umtjudge/prod/app, SSM /umtjudge/\* và kho ECR umtjudge-app, **không sử dụng Access Key tĩnh** trên EC2:

![IAM Role umtjudge-prod-ec2-role Quyền tối thiểu](/images/5-Workshop/10-iam-role.png)

## Bước 3: Kiểm chứng AWS Systems Manager Parameter Store

Mở **AWS Systems Manager -> Parameter Store** (ap-southeast-1) xác nhận 2 tham số cấu hình tập trung đang hoạt động:
- /umtjudge/prod/backup-bucket -> umtjudge-backups-049986643022-ap-southeast-1
- /umtjudge/prod/public-ip -> 13.229.194.139

![AWS Systems Manager Parameter Store](/images/5-Workshop/09-ssm-parameters.png)

## Bước 4: Kiểm chứng EC2 Instance (t3.small), Elastic IP & EBS gp3 Mã Hóa

Mở **Amazon EC2 Console -> Instances** xác nhận máy chủ umtjudge-prod-ec2 (i-014928a180ca1d165) đang ở trạng thái **Running**, vượt qua **3/3 status checks**, gắn Elastic IP 13.229.194.139, IAM Role umtjudge-prod-ec2-role và ổ EBS gp3 30 GB mã hóa AES-256 (DeleteOnTermination: false):

![EC2 Instance umtjudge-prod-ec2 Running và Elastic IP](/images/5-Workshop/02-ec2-instance.png)

## Bước 5: Kiểm chứng VPC Security Group & Ổ Đĩa EBS gp3 Mã Hóa (3,000 IOPS)

Xác nhận umtjudge-prod-sg (sg-01293f6e29e09e145) mở đúng các cổng TCP 22, 80, 443, 4000, và kiểm tra ổ đĩa 30 GiB gp3 (vol-0ee42edf81552afe4) đã bật mã hóa AES-256 (aws/ebs) cùng hiệu năng cố định 3000 IOPS:

![VPC Security Group umtjudge-prod-sg Inbound Rules](/images/5-Workshop/16-vpc-security-group.png)

![Amazon EBS gp3 30 GiB Mã hóa AES-256](/images/5-Workshop/17-ebs-gp3-encrypted.png)
