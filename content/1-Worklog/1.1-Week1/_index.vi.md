---
title: "Tuần 1: Nền tảng AWS, IAM & Kiểm soát chi phí"
date: 2026-10-26
weight: 1
chapter: false
pre: " <b> 1.1. </b> "
---

## Mục tiêu Tuần 1
- Tìm hiểu hạ tầng toàn cầu AWS và chọn ap-southeast-1 (Singapore) tối ưu độ trễ kết nối từ Việt Nam.
- Thiết lập nền tảng bảo mật tài khoản: bật MFA, nắm nguyên tắc Least-Privilege IAM và không lưu Access Key tĩnh.
- Nắm rõ giới hạn AWS Free Tier và lập mô hình dự toán chi phí trên AWS Pricing Calculator.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>26/10/2026 | Tìm hiểu AWS Region, AZ, Mô hình Trách nhiệm chung và bài toán độ trễ UMTJudge | Xác định vùng ap-southeast-1 (~35-50ms từ VN) |
| **Ngày 2**<br>27/10/2026 | Bật MFA tài khoản, nghiên cứu IAM Role, Instance Profile & IMDSv2 | Chốt nguyên tắc bảo mật Zero Static Keys |
| **Ngày 3**<br>28/10/2026 | Phân tích workload UMTJudge (Node 22 + Express 5 + React 19 + Socket.IO + g++ 12.2) | Chốt cấu hình tối ưu burstable 2 vCPU / 2 GB RAM |
| **Ngày 4**<br>29/10/2026 | Đối chiếu AWS Free Tier cho CloudFront, CloudWatch, SNS, SSM, IAM, CloudFormation, Shield | Xác định 7/12 dịch vụ vận hành với $0/tháng |
| **Ngày 5**<br>30/10/2026 | Lập bảng dự toán chi phí ban đầu (~$25.91/tháng 24/7 và ~$8.75/tháng theo lịch) | Hoàn thành bảng dự toán & tài liệu Tuần 1 |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 1
Sau khi thử độ trễ từ Việt Nam sang các vùng châu Á và Mỹ, mình chọn ap-southeast-1 (Singapore) để thí sinh kết nối ổn định hơn. Bảng tính thử trên Pricing Calculator cũng cho thấy 7 trên 12 dịch vụ nằm trong Always Free Tier, phần phí chính khi chạy 24/7 tập trung ở EC2 t3.small, ổ gp3 30 GB và 1 Elastic IP (khoảng $25.91/tháng).

## Tài liệu tham khảo
- AWS Global Infrastructure - https://aws.amazon.com/about-aws/global-infrastructure/
- IAM Best Practices - https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html
- AWS Pricing Calculator - https://calculator.aws/
