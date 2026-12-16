---
title: "Sự kiện 3"
date: 2026-11-14
weight: 3
chapter: false
pre: " <b> 4.3. </b> "
---

## FPT x FCAJ : MASTERY CLOUD

- **Ngày tổ chức:** 14/11/2026
- **Địa điểm:** Văn phòng AWS Việt Nam, Tòa nhà Bitexco Financial Tower, TP. Hồ Chí Minh
- **Vai trò:** Người tham dự (Nguyễn Hồng Gia Thiên - MSSV: `2605700265`)

### Hai nội dung kỹ thuật mình chú ý nhất
1. **Sơ đồ Agent chạy trên Multi-AZ:** Diễn giả đi từng bước qua kiến trúc đặt `Amazon ECS` (`Strands Agent`) trong Private Subnet qua `ALB` và `NAT Gateway` ở 2 Availability Zone, nối tới `Amazon ECR`, `Amazon Bedrock`, `DynamoDB` và `CloudWatch`. Cách đặt riêng hai khung `AWS IAM`, `Secrets Manager` và `Cost Explorer`, `AWS Budgets` ngay bên cạnh giúp mình dễ hình dung phần bảo mật và kiểm soát chi phí đi cùng hệ thống ngay từ lúc thiết kế.
2. **Mô hình xác thực 5 bước (Inbound & Outbound Auth):** Slide chia rõ phần kiểm tra quyền làm hai cửa riêng: **Inbound Auth** (xác thực `JWT` hoặc `IAM` của người gọi trước khi vào Agent) và **Outbound Auth** (giới hạn quyền khi Agent gọi tiếp tới tool hay gateway bên ngoài). Phần này liên hệ khá sát với những gì mình đang làm ở kiểm tra quyền IAM trong **Spec2IAM** và phân quyền `host` / `student` trên **UMTJudge**.

### Ảnh Check-in & Minh Chứng Tham Dự

#### 1. Ảnh Check-in cá nhân tại Văn phòng AWS Việt Nam (Bitexco Financial Tower)
![Ảnh check-in cá nhân tại sự kiện FPT x FCAJ : MASTERY CLOUD ngày 14/11/2026](/images/4-EventParticipated/event3-checkin.jpg)

#### 2. Phần trình bày Kiến trúc AWS Multi-AZ & Quản trị chi phí
![Slide AWS Architecture trong chương trình FPT x FCAJ : MASTERY CLOUD](/images/4-EventParticipated/event3-aws-architecture.jpg)

#### 3. Mô hình xác thực Agent (Inbound Auth & Outbound Auth)
![Slide mô hình 5 bước xác thực Inbound và Outbound Auth tại FPT x FCAJ : MASTERY CLOUD](/images/4-EventParticipated/event3-agent-auth.jpg)
