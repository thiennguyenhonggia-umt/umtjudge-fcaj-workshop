---
title: "Bản đề xuất (Proposal)"
date: 2026-11-09
weight: 2
chapter: false
pre: " <b> 2. </b> "
---

## UMTJudge - Hệ Thống Chấm Bài C++17 & Giám Sát Chống Gian Lận Thời Gian Thực Trên AWS

## 1. Tóm tắt điều hành (Executive Summary)

**UMTJudge** là nền tảng tổ chức thi lập trình và điều tra số chống gian lận thời gian thực (Live Exam Forensics) dành cho các môn học lập trình bậc đại học. Hệ thống được triển khai chuẩn hóa trên **Amazon Web Services (`ap-southeast-1` Singapore)** bằng **AWS CloudFormation (IaC)**, tích hợp **12 dịch vụ AWS (14 tài nguyên được quản lý)** giúp biên dịch & chấm bài C++17 tự động (`GNU g++ 12.2.0`), giám sát phòng thi qua WebSocket, đáp ứng đủ 4 mục tiêu chống gian lận cốt lõi, mã hóa TLS 1.3 và sao lưu mã hóa ngoài máy chủ - với chi phí vận hành chỉ **~$25.91/tháng** (có thể tối ưu xuống **~$8.75/tháng** khi bật tắt theo lịch thi).

## 2. Tuyên bố vấn đề & Giải pháp đề xuất

### Các vấn đề thực tế cần giải quyết
1. **Lỗ hổng Reboot / Live-USB:** Công cụ giám sát cài phía máy trạm dễ bị vô hiệu hóa khi thí sinh khởi động lại máy vào Live-USB hoặc ngắt mạng cục bộ tạm thời.
2. **Vượt rào bằng mạng 4G/5G ngoài:** Không có bộ lọc dải IP phía máy chủ khiến thí sinh dễ chuyển sang phát Wi-Fi 4G/5G để tra cứu công cụ AI hoặc nhắn tin ra ngoài.
3. **Dán mã dị thường & Đạo văn không bị phát hiện kịp thời:** Các hệ thống chấm bài truyền thống chỉ chấm kết quả cuối, bỏ sót hành vi dán khối code lớn (`> 15 dòng` / `> 150 ký tự`), rời cửa sổ liên tục hay sao chép mã giữa các thí sinh.
4. **Thu bài thủ công chậm & Hạ tầng cục bộ thiếu ổn định:** Thu bài thủ công tốn tới 90 phút/ca thi; máy chủ cài rời rạc thiếu HTTPS tự động, thiếu sao lưu mã hóa, thiếu giám sát tập trung và khó tái dựng khi gặp sự cố.

### Giải pháp UMTJudge trên AWS
Chuyển dịch từ *Khám nghiệm máy trạm sau thi* sang **Điều tra số mạng thời gian thực từ máy chủ (Live Server-Side Network Forensics)** kết hợp **C++17 Sandbox Judge**:
- **Mục tiêu 1 - Server-side Heartbeat:** Phát hiện 100% hành vi ngắt kết nối / Reboot / Live-USB (`33ms`).
- **Mục tiêu 2 - IP Subnet Guard:** Chặn tức thì kết nối 4G/mạng ngoài bằng `HTTP 403 IP_NOT_ALLOWED`.
- **Mục tiêu 3 - Giám sát Dán mã, Rời cửa sổ & Quét đạo văn 3-gram:** Bật cảnh báo viền đỏ trực tiếp trên Live Monitor khi dán `> 15 dòng / > 150 ký tự` hoặc chuyển tab, kèm công cụ so sánh đạo văn 2 bên.
- **Mục tiêu 4 - Khóa máy & Thu bài `0 giây`:** Rút ngắn thời gian thu bài từ 90 phút xuống **`0 giây`** (`29ms` phát lệnh khóa + đóng cổng nộp bài `HTTP 403`).

## 3. Kiến trúc giải pháp

![Kiến trúc Production AWS của UMTJudge](/images/2-Proposal/architecture.png)

*Tải tệp nguồn Draw.io:* [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) | *Tải mẫu CloudFormation IaC:* [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml)

### 12 Dịch vụ AWS triển khai thực tế
| # | Dịch vụ AWS | Vai trò trong hệ thống UMTJudge (`ap-southeast-1`) |
|---:|---|---|
| 1 | **AWS Shield Standard** | Chống tấn công DDoS tầng mạng/vận chuyển (L3/L4) tự động tại biên CloudFront. |
| 2 | **Amazon CloudFront** | CDN HTTPS toàn cầu (`HTTP/2 & HTTP/3`, `PriceClass_200`, ép HTTPS, truyền tải động API & WSS). |
| 3 | **Amazon VPC & Elastic IP** | Mạng ảo cô lập và địa chỉ IPv4 tĩnh (`13.229.194.139`). |
| 4 | **VPC Security Group** | Tường lửa stateful ở cấp ENI kiểm soát cổng `22, 80, 443, 4000`. |
| 5 | **Amazon EC2 (`t3.small`)** | Máy chủ Ubuntu 24.04 LTS chạy Docker Compose (`caddy:2-alpine` + `umtjudge-app` Node 22, Express 5, React 19, Socket.IO, `g++ 12.2.0`). |
| 6 | **Amazon EBS (`gp3` 30 GB)** | Ổ đĩa SSD mã hóa AES-256 (`3,000 IOPS`, `DeleteOnTermination: false`) lưu SQLite WAL và 2,969 tệp testcase. |
| 7 | **AWS IAM** | Instance Profile quyền tối thiểu (`umtjudge-prod-ec2-role`, IMDSv2 - tuyệt đối không lưu Access Key tĩnh). |
| 8 | **AWS Systems Manager (SSM)** | Parameter Store (`/umtjudge/prod/backup-bucket`, `/public-ip`) và tự động lấy Dynamic Ubuntu 24.04 AMI. |
| 9 | **Amazon S3** | Kho sao lưu mã hóa AES-256, bật Versioning, chặn công khai 4/4, `DeletionPolicy: Retain`, vòng đời 30 ngày. |
| 10 | **Amazon ECR** | Kho Docker Image riêng tư (`umtjudge-app:1.9.0`, `ScanOnPush: true`, giữ 5 bản gần nhất). |
| 11 | **Amazon CloudWatch** | Log Group `/umtjudge/prod/app` (lưu 14 ngày) và 2 cảnh báo (`HighCPU`, `StatusCheckFailed`). |
| 12 | **Amazon SNS & CloudFormation** | Chủ đề cảnh báo sự cố (`umtjudge-prod-alerts`) và IaC khởi tạo đồng bộ toàn bộ 14 tài nguyên (`umtjudge-prod`). |

## 4. Lộ trình & Mốc triển khai
1. **Giai đoạn 1 (Tuần 1–4) - Nền tảng Cloud & Lưu trữ:** Thiết lập phân quyền tối thiểu IAM, mạng VPC/SG, EBS `gp3` mã hóa, S3 Versioning & Lifecycle.
2. **Giai đoạn 2 (Tuần 5–8) - Container hóa, IaC & Phân phối biên:** Multi-stage Docker + ECR, CloudFormation `umtjudge-prod`, CloudFront CDN, Caddy Auto-SSL, CloudWatch/SNS/SSM.
3. **Giai đoạn 3 (Tuần 9–12) - Đồng bộ dữ liệu, Kiểm thử & Vận hành:** Đồng bộ 225 bài / 1,475 testcases, chạy kiểm thử E2E 19/19, thử tải 30×, rà soát Well-Architected, quay demo & xuất bản Workshop.

## 5. Dự toán ngân sách & Tối ưu chi phí (`ap-southeast-1` Singapore)

Dự toán theo đơn giá On-Demand chính thức trên [AWS Pricing Calculator](https://calculator.aws/):

| Dịch vụ AWS | Quy cách sử dụng | Đơn giá tham chiếu | Chi phí ước tính / tháng (24/7) |
|---|---|---|---:|
| **Amazon EC2** | `t3.small` (2 vCPU, 2 GB RAM, 730 giờ/tháng) | ~$0.0264 / giờ | **$19.27** |
| **Amazon EBS** | `gp3` 30 GB (3,000 IOPS, 125 MB/s) | $0.096 / GB-tháng | **$2.88** |
| **Elastic IP (Public IPv4)** | 1 Public IPv4 gắn EC2 (730 giờ/tháng) | $0.005 / giờ | **$3.65** |
| **Amazon S3** | ~0.20 GB (`2,972` objects, vòng đời 30 ngày) | $0.025 / GB-tháng | **$0.01** |
| **Amazon ECR** | < 1 GB (giữ tối đa 5 images) | $0.10 / GB-tháng | **$0.10** |
| **Amazon CloudFront** | `PriceClass_200` (Always Free Tier: 1 TB + 10M req) | $0.00 | **$0.00** |
| **CloudWatch + SNS + SSM + IAM + CloudFormation + Shield Std** | 1 Log Group (`14d`), 2 Alarms, 1 SNS Topic, 2 SSM Params | $0.00 (Free Tier) | **$0.00** |
| **Tổng chi phí vận hành 24/7** | | | **~$25.91 / tháng** *(~650,000 VNĐ)* |

### Chiến lược tối ưu chi phí (Tiết kiệm 60–75%)
- **Bật/Tắt theo lịch học & thi (Scheduled Start/Stop):** Chỉ bật EC2 ~80 giờ/tháng (4 giờ/ngày × 20 ngày) bằng EventBridge Scheduler giúp giảm chi phí EC2 từ `$19.27` xuống **`~$2.11/tháng`** (tổng hệ thống còn **`~$8.75/tháng`**).
- **Chuyển sang AWS Graviton ARM64 (`t4g.small`):** Giảm ~20% chi phí compute (`~$0.0211/giờ`) và tiết kiệm điện năng hơn.
- **AWS Budgets:** Đặt cảnh báo ngân sách miễn phí (`$15 / $25 / $30`) gửi về SNS `umtjudge-prod-alerts`.

### Minh chứng AWS Billing thực tế (Tài khoản `049986643022`, 16/12/2026)
- **Số dư thực phát sinh đầu tháng đến hiện tại (MTD):** `(USD 0.00)` sau khi khấu trừ Free Tier / Credits; **Dự báo cả tháng hiện tại (Forecast):** `USD 6.56`.
- **Đối chiếu đơn giá thật trên hóa đơn vùng `ap-southeast-1` (Singapore):** `EC2 t3.small` đúng `$0.0264/giờ` (`3 Hrs = USD 0.08`) và `EBS gp3` đúng `$0.096/GB-tháng` (`0.121 GB-Month = USD 0.01`), tổng trước khấu trừ `USD 0.09`; các dịch vụ `CloudFront`, `S3`, `ECR`, `CloudWatch`, `SNS`, `VPC`, `CloudFormation` đều ghi nhận ròng `USD 0.00`.

![AWS Billing Dashboard Home - Tài khoản 049986643022](/images/2-Proposal/11-aws-billing-home.png)

![AWS Bills Chi tiết dịch vụ Singapore t3.small và EBS gp3](/images/2-Proposal/12-aws-bills-breakdown.png)

## 6. Đánh giá rủi ro & Phương án giảm thiểu
| Rủi ro | Mức độ | Khả năng | Phương án giảm thiểu |
|---|---|---|---|
| Hỏng CSDL SQLite khi sao lưu lúc đang thi | Cao | Trung bình | Cron `02:00 UTC` dùng API `.backup()` nguyên tử (WAL-safe) của `better-sqlite3` trước khi đẩy S3 (`--sse AES256`). |
| Treo container ứng dụng giữa giờ thi | Cao | Thấp | Docker `restart: unless-stopped` + Cron Watchdog `/api/ping` 5 phút tự khởi động lại (`RTO ≤ 5 phút`). |
| Sự cố EC2 hoặc mất AZ `ap-southeast-1a` | Cao | Thấp | `EBS DeleteOnTermination: false` + S3 Multi-AZ Versioning + dựng lại qua CloudFormation (`RTO ~15 phút`). |
| Quét brute-force SSH `:22` hoặc truy cập thẳng `:4000` | Trung bình | Trung bình | Tắt SSH mật khẩu (chỉ dùng `.pem`); lộ trình hardening production chuyển sang SSM Session Manager và khóa SG chỉ nhận CloudFront HTTPS `:443` + Managed Prefix List. |

## 7. Kết quả kỳ vọng & Đã kiểm chứng
- **19/19 bài kiểm thử tự động E2E PASS (100%)** trên AWS HTTPS & CloudFront (`C++17 AC 506ms`, `Custom Run 9ms`, đủ 4 mục tiêu chống gian lận).
- **Kiểm thử chịu tải 30× đồng thời VN→SG:** Đạt `100%` thành công, độ trễ trung vị `p50 = 198ms`.
- **Đồng bộ dữ liệu 100%** giữa Local, EC2 EBS và Amazon S3 (`225/248` bài tập có `1,475` testcases chính thức).
