---
title: "Sự kiện 3"
date: 2026-11-14
weight: 3
chapter: false
pre: " <b> 4.3. </b> "
---

## FCAJ x FPTU: Cloud Mastery 1 - AI in Enterprise

- **Thời gian:** Sáng Thứ Bảy, ngày 14/11/2026
- **Địa điểm:** Văn phòng AWS Việt Nam, Tầng 26, Tòa nhà Bitexco Financial Tower, TP. Hồ Chí Minh
- **Đơn vị tổ chức:** First Cloud AI Journey (FCAJ / AWS Study Group VN) phối hợp cùng Đại học FPT (FPT University)
- **Người tham dự:** Nguyễn Hồng Gia Thiên - MSSV: `2605700265`

### Nội dung chương trình & Diễn giả

1. **Phiên 1 - `From Prototype to Production: Secure, Reliable, Scalable Enterprise AI on the Cloud`** (**Khang Duong**, FCAJ): Phân tích những điểm nghẽn khi đưa hệ thống AI từ bản chạy thử lên môi trường doanh nghiệp, đặc biệt ở chi phí, độ ổn định và bảo mật.
2. **Phiên 2 - `From prototype to production - CASE STUDY`** (**Phuong Huyen**, AI Engineer Fresher, FPT Software): So sánh hướng làm một nền tảng Agent dùng chung thay vì mỗi nhóm tự dựng lại từ đầu, đi qua bài toán dữ liệu thời gian thực, observability, bảo mật và quá trình chuyển sang **Amazon Bedrock AgentCore**.
3. **Phiên 3 - `The Core of Agent`** (**Khuong Huynh** & **Bao Nguyen**): Giới thiệu chi tiết **Amazon Bedrock AgentCore** (AgentCore Memory, Inbound Auth & Outbound Auth / AgentCore Identity), sơ đồ kiến trúc Multi-AZ dùng `Amazon ECS` / Fargate (`Strands Agent`), `ALB`, `NAT Gateway`, `Amazon ECR`, `Amazon Bedrock`, `DynamoDB`, `CloudWatch` cùng phần demo thực tế trợ lý hỗ trợ CNTT (`Trợ lý IT`).
4. **Phần kết:** Giao lưu hỏi đáp (Q&A) và minigame `AI In Enterprise` trên `QUIZ.com`.

### Hai điểm kỹ thuật mình chú ý nhất từ các slide
1. **Đặt bảo mật và chi phí đi cùng hạ tầng ngay từ lúc thiết kế:** Ở slide kiến trúc Multi-AZ chạy `Amazon ECS` và `Strands Agent`, diễn giả đặt hai khung `AWS IAM`, `AWS Secrets Manager` và `AWS Cost Explorer`, `AWS Budgets` nằm song song với cụm ứng dụng chính. Cách bố trí này khá giống cấu trúc mình đang giữ trên **UMTJudge** khi gắn sẵn IAM Role, cảnh báo CloudWatch và kiểm soát chi phí ngay trong cùng stack CloudFormation.
2. **Phân lớp Inbound Auth & Outbound Auth (5 bước):** Slide của phần *The Core of Agent* chia rõ hai bước kiểm soát: **Inbound Auth** (xác thực `JWT` hoặc `IAM` của người gọi trước khi vào Agent) và **Outbound Auth** (giới hạn quyền khi Agent gọi tiếp ra tool hay gateway bên ngoài). Cách tư duy phân quyền theo chiều gọi này liên hệ rất sát với bài toán kiểm tra IAM Policy bằng Z3 SMT mà mình làm trong **Spec2IAM**.

### Ảnh Check-in & Minh Chứng Tham Dự

#### 1. Ảnh Check-in cá nhân tại Văn phòng AWS Việt Nam (Bitexco Financial Tower)
![Ảnh check-in cá nhân tại sự kiện FCAJ x FPTU: Cloud Mastery 1 ngày 14/11/2026](/images/4-EventParticipated/event3-checkin.jpg)

#### 2. Phần trình bày Kiến trúc AWS Multi-AZ & Quản trị chi phí
![Slide AWS Architecture trong chương trình FCAJ x FPTU: Cloud Mastery 1](/images/4-EventParticipated/event3-aws-architecture.jpg)

#### 3. Mô hình xác thực Agent (Inbound Auth & Outbound Auth)
![Slide mô hình 5 bước xác thực Inbound và Outbound Auth tại FCAJ x FPTU: Cloud Mastery 1](/images/4-EventParticipated/event3-agent-auth.jpg)
