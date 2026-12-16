---
title: "Giám sát, Kiểm thử & Chi phí"
date: 2026-12-15
weight: 5
chapter: false
pre: " <b> 5.5. </b> "
---

## 1. Xác minh Giám sát Tập trung, Cảnh báo & Tự phục hồi

### Amazon CloudWatch Logs (/umtjudge/prod/app, lưu 14 ngày)
Mỗi 5 phút, /usr/local/bin/umtjudge-cw-ship.sh kiểm tra /api/ping, thu thập RAM/đĩa/load + log container mới nhất và đẩy lên CloudWatch bằng quyền **write-only** logs:PutLogEvents (đã xác minh logs:GetLogEvents bị chặn AccessDeniedException, chống chỉnh sửa/xóa log kiểm toán):

![CloudWatch Log Group /umtjudge/prod/app Log sự kiện thực tế](/images/5-Workshop/06-cloudwatch-logs.png)

### Amazon CloudWatch Alarms (HighCPU & StatusCheckFailed) -> Amazon SNS
Cả hai cảnh báo đang giám sát liên tục EC2 và nối trực tiếp tới **Amazon SNS (umtjudge-prod-alerts)**:

![Amazon CloudWatch Alarms trạng thái OK](/images/5-Workshop/07-cloudwatch-alarms.png)

![Amazon SNS Topic umtjudge-prod-alerts](/images/5-Workshop/08-sns-topic.png)

## 2. Kết quả Kiểm thử Tự động E2E & Chịu tải (19/19 PASS)

| Hạng mục kiểm thử | Kết quả đo thực tế trên AWS Production |
|---|---|
| **HTTPS & Edge Delivery** | Caddy Auto-SSL (51ms) & CloudFront HTTP/3 (182ms), 200 OK TLS 1.3 |
| **Chấm C++17 Sandbox (g++ 12.2.0)** | Custom Run 9ms | AC (100%) 506ms | WA 498ms | CE 510ms | TLE 4986ms |
| **Mục tiêu 1 - Heartbeat Reboot/Live-USB** | Phát hiện ngắt kết nối & kết nối lại từ phía máy chủ (33ms) |
| **Mục tiêu 2 - IP Subnet Guard** | Chặn tức thì IP ngoài dải cho phép với mã HTTP 403 IP_NOT_ALLOWED (104ms) |
| **Mục tiêu 3 - Dán mã, Rời cửa sổ & Đạo văn** | Bắt dán mã >150 ký tự / >15 dòng (117ms) & rời tab thời gian thực + diff 3-gram |
| **Mục tiêu 4 - Khóa 0 giây & Đóng cổng** | Phát lệnh khóa tức thời 0 giây (29ms) + đóng cổng nộp bài trả HTTP 403 |
| **Kiểm thử chịu tải (VN -> SG)** | 30 request đồng thời -> **100% thành công**, trung vị **p50 = 198ms** |
| **Đồng bộ dữ liệu (Local / EC2 / S3)** | 35 tài khoản, 248 bài tập (225 bài có 1,475 testcases / 2,969 tệp), 21 kỳ thi, 189+ bài nộp (198 tổng / 142 chính thức trên Dashboard live) |

## 3. Minh chứng Production & Video Demo

Kiểm tra nhanh trạng thái hoạt động của cả 2 endpoint Production trong 5 giây:
```bash
curl -sI https://umtjudge.13-229-194-139.sslip.io | head -n 5
curl -s https://di62f176wx93d.cloudfront.net/api/ping
```

- **Tên miền HTTPS Live 24/7:** https://umtjudge.13-229-194-139.sslip.io
- **Link CloudFront CDN Live:** https://di62f176wx93d.cloudfront.net
- **Video Demo màn hình đôi chi tiết (04:22, 14 phân cảnh Học sinh | Giáo viên trên AWS thật):** [Demo_UMTJudge_AWS_Full_5p.mp4](/videos/Demo_UMTJudge_AWS_Full_5p.mp4) (1604x720, 25 fps, H.264, 12.15 MB).

### Video Demo Trực Tiếp Trên AWS Production (04:22, 14 Phân Cảnh)

<video controls preload="metadata" playsinline poster="https://thiennguyenhonggia-umt.github.io/umtjudge-fcaj-workshop/images/5-Workshop/demo-01-cdn-https-login.png" style="width:100%;max-width:960px;border-radius:8px;box-shadow:0 8px 24px rgba(0,0,0,0.2);background:#000;">
  <source src="https://thiennguyenhonggia-umt.github.io/umtjudge-fcaj-workshop/videos/Demo_UMTJudge_AWS_Full_5p.mp4" type="video/mp4">
  Trình duyệt không hỗ trợ phát video HTML5 trực tiếp. <a href="https://thiennguyenhonggia-umt.github.io/umtjudge-fcaj-workshop/videos/Demo_UMTJudge_AWS_Full_5p.mp4">Tải trực tiếp tệp MP4 demo</a>.
</video>

### Ảnh chụp trực tiếp từ hệ thống thật trên AWS (CloudFront & EC2)
1. **Màn hình đăng nhập Thí sinh thực tế qua Amazon CloudFront CDN (di62f176wx93d.cloudfront.net, 219ms):**
![Màn hình đăng nhập CloudFront trực tiếp trên AWS](/images/5-Workshop/demo-01-cdn-https-login.png)

2. **Quản lý Bộ Test - Nội dung tệp .inp / .out thật của test01 (PS6_TL_1 trên AWS EBS & S3):**
![Nội dung Test Case INP và OUT trên AWS](/images/5-Workshop/demo-02-testcase-inp-out.png)

3. **Chấm bài C++17 trực tiếp trên AWS Sandbox (ACCEPTED 100/100 điểm, 12/12 test, 83ms):**
![Chấm bài C++17 trực tiếp đạt 100 điểm trên AWS](/images/5-Workshop/demo-03-cpp17-judge-live.png)

4. **Mục tiêu 1 - Giám sát Live Monitor phát hiện mất kết nối qua Server-Side Heartbeat (Đang làm bài: 0, thẻ Cần chú ý):**
![Server-Side Heartbeat phát hiện mất kết nối trên Live Monitor](/images/5-Workshop/demo-07-heartbeat-reboot.png)

5. **Mục tiêu 3A - Viền đỏ cảnh báo và nhãn VỪA DÁN CODE bật trực tiếp khi dán khối mã >15 dòng:**
![Cảnh báo Dán mã dị thường trên Giám thị Live Monitor](/images/5-Workshop/demo-08-paste-burst-alert.png)

6. **Mục tiêu 3B - Hộp cảnh báo Tín Hiệu Rời Cửa Sổ Làm Bài trên màn hình Thí sinh (2 / 3 tín hiệu):**
![Cảnh báo rời cửa sổ làm bài 2 trên 3 tín hiệu](/images/5-Workshop/demo-04-anticheat-tab-paste.png)

7. **Mục tiêu 4 - Khóa toàn phòng, đóng cổng nộp bài (Cổng: KHÓA) và banner Yêu Cầu Mở Khóa (Cứu hộ 1):**
![Khóa phòng thi đóng cổng nộp bài và Yêu cầu mở khóa](/images/5-Workshop/demo-05-gate403-unlock.png)

8. **Trung tâm Thống kê & Báo cáo Kỳ thi trực tuyến (142 bài chính thức / 198 tổng bài nộp, biểu đồ 3D Isometric):**
![Trung tâm Thống kê Báo cáo Kỳ thi và Biểu đồ 3D trên AWS](/images/5-Workshop/demo-06-3d-stats-halloffame.png)

## 4. Dự toán & Tối ưu Chi phí (ap-southeast-1 Singapore)

### Minh chứng AWS Billing & Free Tier thực tế trên Console (16/12/2026)
- **AWS Billing Dashboard (049986643022):** Số dư ròng đầu tháng đến hiện tại (USD 0.00), dự báo cả tháng hiện tại USD 6.56, tổng 21 dịch vụ đang hoạt động.
- **Chi tiết hóa đơn (ap-southeast-1 Singapore):** Khớp chính xác đơn giá dự toán: EC2 t3.small $0.0264/giờ (3 Hrs = USD 0.08) và EBS gp3 $0.096/GB-tháng (0.121 GB-Month = USD 0.01, ròng (USD 0.00) sau khấu trừ Free Tier/Credit); CloudFront, CloudWatch, SNS, VPC, S3, ECR và CloudFormation đều đạt ròng USD 0.00.
- **AWS Free Tier Usage:** 16 gói Free Tier đang sử dụng, **0 / 16** dịch vụ chạm hoặc vượt ngưỡng (Amazon SNS 1.10% hiện tại / 2.13% dự báo, CloudWatch Alarms 0.15%, KMS 0.10%).

![AWS Billing Dashboard Home - Tài khoản 049986643022](/images/5-Workshop/11-aws-billing-home.png)

![AWS Bills Chi tiết từng dịch vụ Singapore t3.small và EBS gp3](/images/5-Workshop/12-aws-bills-breakdown.png)

![AWS Free Tier Usage - 0/16 dịch vụ vượt ngưỡng](/images/5-Workshop/13-aws-freetier-usage.png)

| Dịch vụ AWS | Quy cách tài nguyên | Đơn giá tham chiếu | Chi phí ước tính / tháng (24/7) |
|---|---|---|---:|
| **Amazon EC2** | t3.small (2 vCPU, 2 GB RAM, 730 giờ/tháng) | ~$0.0264 / giờ | **$19.27** |
| **Amazon EBS** | gp3 30 GB (3,000 IOPS, 125 MB/s) | $0.096 / GB-tháng | **$2.88** |
| **Elastic IP (Public IPv4)** | 1 Public IPv4 gắn EC2 (730 giờ/tháng) | $0.005 / giờ | **$3.65** |
| **Amazon S3** | ~0.20 GB (2,972 objects, vòng đời 30 ngày) | $0.025 / GB-tháng | **$0.01** |
| **Amazon ECR** | < 1 GB (giữ tối đa 5 images) | $0.10 / GB-tháng | **$0.10** |
| **Amazon CloudFront** | PriceClass_200 (Always Free Tier: 1 TB + 10M req) | $0.00 | **$0.00** |
| **CloudWatch + SNS + SSM + IAM + CloudFormation + Shield Std** | 1 Log Group (14d), 2 Alarms, 1 SNS Topic, 2 SSM Params | $0.00 (Free Tier) | **$0.00** |
| **Tổng chi phí 24/7 (On-Demand)** | | | **~$25.91 / tháng** *(~650,000 VNĐ)* |

### Các biện pháp tối ưu chi phí đã áp dụng & đề xuất
1. **Chọn đúng cấu hình t3.small + EBS gp3:** Tránh cấp phát thừa (m5.large tốn $70+/tháng), trong khi gp3 đạt 3,000 IOPS (gấp 33x so với gp2 ở mức 30 GB) mà rẻ hơn ~20%.
2. **Tự động dọn dữ liệu cũ bằng Lifecycle:** S3 tự xóa sau 30 ngày (phiên bản cũ 14 ngày), ECR giữ tối đa 5 bản, CloudWatch Logs giữ 14 ngày.
3. **Bật/Tắt theo lịch thi (Giảm 60-75%):** Tắt EC2 ngoài giờ học/thi (~80 giờ/tháng qua EventBridge Scheduler) giúp chi phí EC2 chỉ còn **~$2.11/tháng**, tổng hệ thống còn **~$8.75/tháng**.
4. **AWS Graviton (t4g.small) & AWS Budgets:** Chuyển sang ARM64 tiết kiệm thêm ~20%; đặt **AWS Budgets** miễn phí ở ngưỡng $15 / $25 / $30 báo về SNS umtjudge-prod-alerts.

### Minh chứng Lifecycle Tự Xóa Giảm Phí Lưu Trữ (ExpireOldBackupsAfter30Days)
![Amazon S3 Lifecycle 30 ngày kiểm soát chi phí](/images/5-Workshop/20-s3-lifecycle-rule.png)
