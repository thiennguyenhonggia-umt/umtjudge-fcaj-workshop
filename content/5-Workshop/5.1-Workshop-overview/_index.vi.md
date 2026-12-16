---
title: "Tổng quan Workshop"
date: 2026-12-16
weight: 1
chapter: false
pre: " <b> 5.1. </b> "
---

## 1. Kiến trúc & 6 Luồng Dữ Liệu Thực Tế

![Kiến trúc Production AWS của UMTJudge](/images/5-Workshop/architecture.png)

### Luồng dữ liệu & điều khiển đầu-cuối (End-to-End)
1. **Truy cập CDN HTTPS:** Người dùng (`Web / .EXE`) kết nối qua `TLS 1.3` (`HTTP/2 & HTTP/3`), đi qua **AWS Shield Standard** và **Amazon CloudFront** (`di62f176wx93d.cloudfront.net`) vào **Amazon VPC** (`13.229.194.139`, Security Group `umtjudge-prod-sg`).
2. **Truy cập Tên miền chính HTTPS/WSS:** Người dùng qua `https://umtjudge.13-229-194-139.sslip.io` đi vào cổng `443` của container `caddy:2-alpine` (tự cấp chứng chỉ Let's Encrypt TLS 1.3) rồi Reverse Proxy nội bộ tới `umtjudge-app:4000`.
3. **Chấm C++17 & Giám sát trực tuyến:** Bên trong **Amazon EC2 (`t3.small`)**, `umtjudge-app` (Node 22 + Express 5 + React 19) đẩy bài nộp qua hàng đợi `GNU g++ 12.2.0`, vận hành phòng thi thời gian thực Socket.IO WSS + động cơ chống gian lận 4 mục tiêu và lưu SQLite WAL cùng 2,969 file testcases trên **Amazon EBS `gp3`** mã hóa AES-256.
4. **Định danh, Cấu hình, Image & Sao lưu không khóa tĩnh:** EC2 dùng **AWS IAM Role (`umtjudge-prod-ec2-role`)** qua IMDSv2 để đọc `/umtjudge/prod/backup-bucket` từ **SSM Parameter Store**, đẩy container image (`1.9.0`) lên **Amazon ECR** và sao lưu nguyên tử SQLite `.backup()` lúc `02:00 UTC` lên **Amazon S3** (`--sse AES256`, Versioning).
5. **Giám sát & Cảnh báo sự cố:** Cron mỗi 5 phút đẩy tình trạng sức khỏe & log container (quyền IAM write-only) lên **Amazon CloudWatch Logs** (`/umtjudge/prod/app`, lưu 14 ngày). Hai **CloudWatch Alarms** (`HighCPU > 80%`, `StatusCheckFailed > 0`) tự động gửi cảnh báo qua **Amazon SNS** (`umtjudge-prod-alerts`).
6. **Hạ tầng bằng mã (IaC):** **AWS CloudFormation** (`umtjudge-prod`) khởi tạo đồng nhất toàn bộ 14 tài nguyên AWS.

## 2. Đối chiếu 6 Trụ Cột AWS Well-Architected Framework

| Trụ cột | Triển khai thực tế trên `umtjudge-prod` |
|---|---|
| **Operational Excellence** | IaC `CloudFormation` (`14` tài nguyên), triển khai 1 lệnh `deploy-to-ec2.ps1`, lưu phiên bản ECR (`Keep 5`), SSM Parameter Store, đẩy log CloudWatch & Watchdog `/api/ping` mỗi 5 phút, kiểm thử tự động E2E `19/19 PASS`. |
| **Security** | Zero static AWS keys (IAM Instance Profile + IMDSv2), Least-Privilege theo đúng ARN (CloudWatch write-only), TLS 1.3 in-transit, AES-256 at-rest (EBS & S3), S3 Block Public Access (4/4), ECR `ScanOnPush`, AWS Shield Std, Argon2 RBAC, IP Subnet Guard (`403`), cô lập Hidden Testcase. |
| **Reliability** | `EBS DeleteOnTermination: false`, `S3 DeletionPolicy: Retain` + Versioning (11 số 9), sao lưu nguyên tử WAL-safe `.backup()`, Docker `restart: unless-stopped` + Watchdog 5 phút (`RTO ≤ 5 phút` container / `~15 phút` host, `RPO ≤ 24 giờ` có thể chỉnh `≤ 15 phút`), Elastic IP. |
| **Performance Efficiency** | Vùng `ap-southeast-1` (Singapore), CloudFront `HTTP/2 & HTTP/3` (`p50 = 198ms` tải 30×), `t3.small` burstable + 2 GB Swap (`load 0.00`), `EBS gp3` `3,000 IOPS`, hàng đợi chấm tuần tự (`C++17 AC 506ms`), lộ trình scale ngang Multi-AZ (ALB + ASG + Redis + RDS Multi-AZ + SQS). |
| **Cost Optimization** | `~$25.91/tháng` 24/7 (7/12 dịch vụ AWS nằm trong Always Free Tier), CloudFront `PriceClass_200`, Lifecycle (`S3 30d`, `ECR Keep 5`, `CW 14d`), bật tắt theo lịch giảm **60–75%** còn `~$8.75/tháng`, lộ trình Graviton `t4g.small` & AWS Budgets. |
| **Sustainability** *(Checklist)* | Right-sizing `t3.small` (`31%` đĩa, `46%` RAM), vòng đời tự xóa dữ liệu cũ, nén CDN giảm truyền tải xuyên vùng, Docker multi-stage gọn nhẹ (`caddy:2-alpine` ~12 MB). |
