---
title: "Nhật ký công việc"
date: 2026-10-26
weight: 1
chapter: false
pre: " <b> 1. </b> "
---

## Nhật Ký Công Việc 12 Tuần (Worklog)

Phần Worklog ghi lại chi tiết quá trình học tập, thực hành lab AWS, thiết kế kiến trúc, triển khai Production và kiểm thử dự án **UMTJudge** xuyên suốt chương trình First Cloud AI Journey.

| Tuần | Thời gian | Trọng tâm công việc | Kết quả đạt được |
|---|---|---|---|
| [Tuần 1](1.1-Week1/) | 26/10/2026 - 29/10/2026 | Nền tảng AWS, IAM & Quản lý chi phí | Bật MFA, phân quyền Least-Privilege IAM, thiết lập nhận thức chi phí Free Tier |
| [Tuần 2](1.2-Week2/) | 30/10/2026 - 03/11/2026 | Amazon VPC, Security Group & Elastic IP | Thiết kế tường lửa stateful theo cổng, gán IP tĩnh Elastic IP |
| [Tuần 3](1.3-Week3/) | 04/11/2026 - 07/11/2026 | Amazon EC2, EBS `gp3` & Quản trị Linux | Triển khai Ubuntu 24.04 LTS trên `t3.small`, Swap 2 GB, mã hóa EBS `gp3` AES-256 |
| [Tuần 4](1.4-Week4/) | 08/11/2026 - 11/11/2026 | Amazon S3, Versioning & Lifecycle | Bật mã hóa SSE-S3 AES-256, chặn truy cập công khai 4/4, vòng đời 30 ngày |
| [Tuần 5](1.5-Week5/) | 12/11/2026 - 16/11/2026 | Docker Multi-stage & Amazon ECR | Đóng gói Node 22 + GNU `g++ 12.2.0` + Caddy, bật quét lỗ hổng `ScanOnPush` |
| [Tuần 6](1.6-Week6/) | 17/11/2026 - 20/11/2026 | Hạ tầng bằng mã (AWS CloudFormation) | Viết `cloudformation-ec2.yaml` dựng tự động 14 tài nguyên thuộc 12 dịch vụ AWS |
| [Tuần 7](1.7-Week7/) | 21/11/2026 - 24/11/2026 | Amazon CloudFront, AWS Shield Std & Caddy Auto-SSL | Cấu hình TLS 1.3, HTTP/2 & HTTP/3, truyền tải WebSocket/REST không cache nhầm |
| [Tuần 8](1.8-Week8/) | 25/11/2026 - 29/11/2026 | Giám sát CloudWatch Logs, Alarms, SNS & SSM | Luồng log `/umtjudge/prod/app`, cảnh báo `HighCPU`/`StatusCheckFailed`, SSM Parameter Store |
| [Tuần 9](1.9-Week9/) | 30/11/2026 - 03/12/2026 | Di chuyển dữ liệu & Đồng bộ Testcase đa nền tảng | Sửa lỗi đường dẫn `\` → `/` Linux, đồng bộ 225 bài / 2,969 file testcases lên EC2 & S3 |
| [Tuần 10](1.10-Week10/) | 04/12/2026 - 07/12/2026 | Kiểm chứng 4 Mục tiêu Chống gian lận trên AWS | Chạy thật Heartbeat (`33ms`), IP Guard (`403`), Paste/Blur, Khóa `0s` & Đóng cổng `403` |
| [Tuần 11](1.11-Week11/) | 08/12/2026 - 12/12/2026 | Rà soát Well-Architected, E2E 19/19 & Tải 30× | Đạt 19/19 E2E PASS, tải 30× VN→SG (`p50=198ms`), cron sao lưu SQLite WAL-safe |
| [Tuần 12](1.12-Week12/) | 13/12/2026 - 16/12/2026 | Hoàn thiện Sơ đồ AWS4, Quay Demo & Workshop | Chuẩn hóa sơ đồ `.xml`, quay video demo 4p22 thực tế, hoàn thiện Workshop song ngữ |
