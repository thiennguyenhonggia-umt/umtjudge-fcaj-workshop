---
title: "FallGuard AI PRO: Kiến trúc AWS Multi-AZ 30+ dịch vụ"
date: 2026-12-23
weight: 2
chapter: false
pre: " <b> 3.2. </b> "
---

| Thông tin | Chi tiết |
|---|---|
| **Tác giả** | Nguyễn Hồng Gia Thiên (Thiên Nguyễn) - MSSV: 2605700265 |
| **Nơi đăng tải** | Nhóm cộng đồng [AWS Study Group - First Cloud AI Journey](https://web.facebook.com/groups/awsstudygroupfcj) |
| **Liên kết bài đăng** | [Xem bài đăng FallGuard AI PRO trên AWS Study Group](https://www.facebook.com/share/p/1KL7L8uWWJ/) ([Permalink gốc](https://www.facebook.com/groups/awsstudygroupfcj/permalink/2380754382689520/)) |
| **Kho mã nguồn AWS IaC** | [FallGuard-AI-PRO-AWS trên GitHub](https://github.com/thiennguyenhonggia-umt/FallGuard-AI-PRO-AWS) |
| **Bản chạy thử thực tế** | [FallGuard AI PRO trên CloudFront](https://df1dect2ftaaa.cloudfront.net) |

## Minh chứng bài đăng trên AWS Study Group

![Minh chứng bài đăng FallGuard AI PRO - Phần đầu và 4 bài toán kỹ thuật](/images/3-BlogsPosted/fallguard-fb-post.png)

![Minh chứng bài đăng FallGuard AI PRO - Sơ đồ kiến trúc và thảo luận chi phí](/images/3-BlogsPosted/fallguard-fb-post-comments.png)

## Bài toán đặt ra

Khi đưa một hệ thống AI y tế phát hiện té ngã thời gian thực (sử dụng MoveNet/YOLO Pose từ luồng camera) lên vận hành trên AWS, mô hình single-server ban đầu gặp 4 nút thắt kỹ thuật rõ rệt:

1. **Bão đồng bộ WebSocket và vòng lặp cảnh báo:** Khi nhiều màn hình điều dưỡng cùng kết nối WebSocket, nếu dữ liệu nhận qua WebSocket vô tình bị gửi ngược lại API `/ingest` thì hệ thống sẽ tự khuếch đại thành vòng lặp cảnh báo ảo.
2. **Độ trễ suy luận AI so với chi phí hạ tầng:** Chạy GPU 24/7 cho những khung giờ ít người qua lại rất tốn kém, trong khi các container CPU ONNX cần phân bổ RAM hợp lý và tự động co giãn theo tải thực tế.
3. **Bỏ sót cảnh báo khẩn cấp:** Gửi webhook một chiều không đảm bảo điều dưỡng đã tiếp nhận ca ngã; hệ thống cần một máy trạng thái theo dõi thời gian chờ và leo thang cảnh báo tự động nếu chưa có người xác nhận.
4. **Chi phí ngầm của hạ tầng Multi-AZ:** Các thành phần chạy liên tục như ECS tasks, EC2, RDS và ElastiCache sẽ đội chi phí hàng tháng nếu không có cơ chế cảnh báo và chế độ ngủ đông khi không trình diễn.

## Tổng quan kiến trúc AWS Multi-AZ (30+ dịch vụ)

![Sơ đồ kiến trúc AWS Multi-AZ FallGuard AI PRO](/images/3-BlogsPosted/fallguard-aws-architecture.png)

| Tầng kiến trúc | Các dịch vụ AWS chính | Vai trò và thiết kế chi tiết |
|---|---|---|
| **Edge, Bảo mật Zero-Trust & Xác thực** | Amazon CloudFront (HTTP/3), CloudFront Functions, AWS WAFv2, Amazon Cognito, AWS KMS CMK, AWS CloudTrail, Amazon GuardDuty, Secrets Manager & SSM | Phân phối React SPA và trọng số mô hình AI từ S3 kèm header COOP/COEP hỗ trợ WASM đa luồng; chặn tấn công OWASP và giới hạn tốc độ ở Edge qua WAFv2; xác thực JWT với Cognito và mã hóa khóa tự xoay vòng qua KMS CMK. |
| **Xử lý Multi-AZ & Lưu trữ trạng thái** | Multi-AZ ALB, Amazon EC2 (`t3.medium`), Amazon ECR, ECS Fargate + Application Auto Scaling, RDS PostgreSQL 15, ElastiCache Redis | ALB phân tải có trọng số giữa EC2 Docker/Nginx và cụm ECS Fargate chạy ONNX (`1-4` tasks, ngưỡng `65%` CPU), kết hợp RDS PostgreSQL 15 và Redis theo dõi nhịp tim worker mỗi `30s`. |
| **Serverless Event-Driven & Leo thang sự cố** | API Gateway (HTTP & WebSocket), SQS + DLQ, 7 AWS Lambda, Amazon DynamoDB, AWS Step Functions, S3 MediaBucket, Amazon SES, Amazon SNS, Amazon Polly | Đưa sự kiện `/ingest` qua hàng đợi SQS để chống tràn tải, lưu nhật ký vào DynamoDB, phát sự kiện thời gian thực qua WebSocket, dùng Step Functions chờ `60s` để leo thang cảnh báo cấp `L2` nếu chưa được tiếp nhận, đồng thời đọc cảnh báo tiếng Việt qua Amazon Polly và gửi email HTML qua SES/SNS. |
| **GenAI Insights, AI FinOps & Giám sát** | Amazon Bedrock (Nova Micro), AWS Budgets, Cost Anomaly Detection, Amazon EventBridge, Amazon CloudWatch | Dùng Bedrock Nova Micro tóm tắt báo cáo ca trực và phân tích chi phí bất thường; kết hợp AWS Budgets ngưỡng `$25/tháng`, Cost Anomaly Detection và nút Eco Mode giúp giảm hơn `70%` chi phí ngoài giờ demo. |

## 7 kinh nghiệm thực chiến với CloudFormation và vận hành Production

1. **Ngắt triệt để vòng lặp WebSocket -> `/ingest`:** Gắn cờ phân biệt nguồn đồng bộ và lọc trùng lặp theo sự kiện ở cả phía client lẫn worker Lambda để không bao giờ đẩy ngược cảnh báo đồng bộ vào hàng đợi xử lý.
2. **Khai báo `DependsOn` tường minh cho tài nguyên Edge:** Tách bạch thứ tự khởi tạo CloudFront OAC, WAFv2 WebACL và S3 BucketPolicy nhằm tránh lỗi race condition khi triển khai CloudFormation lần đầu.
3. **Làm mới Cache CloudFront ngay sau khi vá frontend:** Sau khi thay thế bundle đã build lên S3, cần tạo CloudFront Invalidation cho `index.html` và tệp JS tương ứng để trình duyệt người dùng tải đúng bản vá mới nhất.
4. **Dùng SQS + DLQ làm vùng đệm trước tầng ghi dữ liệu:** Đệm toàn bộ luồng telemetry qua SQS giúp Lambda xử lý theo lô (`Batch=10`) ổn định, tránh làm cạn kết nối RDS khi nhiều camera cùng gửi cảnh báo.
5. **Tận dụng trạng thái `Wait` của Step Functions thay cho vòng lặp polling:** Chờ `60s` xác nhận tiếp nhận ca ngã bằng Step Functions vừa chính xác vừa gần như không phát sinh chi phí chờ.
6. **Tích hợp sẵn chế độ Eco Mode trong cùng CloudFormation Stack:** Cho phép đưa ECS Fargate về `0` task hoặc tạm dừng EC2 khi không demo để giữ mức phí thử nghiệm quanh `$10–25/tháng` (so với khoảng `$120–160/tháng` khi chạy Multi-AZ `24/7`).
7. **Kết hợp EventBridge, Cost Anomaly Detection và Bedrock cho bài toán FinOps:** Tự động phát hiện bất thường chi tiêu hàng ngày và giải thích nguyên nhân thay đổi chi phí ngay trong luồng giám sát.
