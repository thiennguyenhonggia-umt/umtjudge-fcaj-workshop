---
title: "Tự đánh giá"
date: 2026-12-16
weight: 6
chapter: false
pre: " <b> 6. </b> "
---

**Sinh viên:** Nguyễn Hồng Gia Thiên - **MSSV:** `2605700265`

| # | Tiêu chí đánh giá | Mức độ | Tự nhận xét thực tế |
|---:|---|---|---|
| 1 | **Kiến thức chuyên môn & Kỹ năng AWS** | Tốt | Tự tay cấu hình và kiểm chứng 12 dịch vụ AWS (`CloudFormation`, `EC2`, `EBS gp3`, `S3`, `IAM`, `CloudFront`, `Shield Std`, `ECR`, `CloudWatch`, `SNS`, `SSM`, `VPC/EIP`) tại `ap-southeast-1`. |
| 2 | **Khả năng tự học & Nghiên cứu** | Tốt | Tự truy vết và xử lý các lỗi thực tế khá khó tìm như dấu `\` Windows làm trống testcase trên Linux Docker, lỗi `SQLITE_CORRUPT` khi copy thô WAL, và CloudFront làm gãy WebSocket. |
| 3 | **Tính chủ động trong công việc** | Tốt | Chủ động viết bộ kiểm thử tự động 19 tình huống, đo chịu tải 30 request VN-SG (`p50=198ms`), cài thêm Watchdog 5 phút và đẩy log CloudWatch định kỳ. |
| 4 | **Tinh thần trách nhiệm** | Tốt | Đối chiếu từng thành phần sơ đồ với `umtjudge-prod`, chụp đủ 22 ảnh AWS Console (tài nguyên + Billing/Free Tier) và luôn dọn sạch dữ liệu thử nghiệm trên DB chính sau khi quay demo. |
| 5 | **Kỷ luật & Tuân thủ quy định** | Tốt | Giữ đúng nguyên tắc không lưu Access Key tĩnh (`IMDSv2` + IAM Role), bật quyền write-only cho CloudWatch Logs, cấu hình vòng đời giảm phí và hoàn thiện song ngữ. |
| 6 | **Kỹ năng giải quyết vấn đề** | Tốt | Sửa nhanh lỗi build `Dockerfile` Tầng 1, lỗi `EPIPE` khi sinh output bài `PS6_ON_2`, lỗi CRLF khi pipe bash từ PowerShell và lỗi template Hugo `v0.172.3`. |
| 7 | **Kỹ năng giao tiếp & Trình bày** | Khá / Tốt | Trình bày rõ ràng tài liệu song ngữ, sơ đồ luồng `1-6` và bộ 15 câu hỏi vấn đáp; đang luyện thêm cách giải thích kiến trúc gọn hơn khi trả lời trực tiếp. |
| 8 | **Tinh thần hợp tác & Đóng góp** | Tốt | Đóng gói template CloudFormation/Docker dễ chạy lại cho người khác và chia sẻ bài nghiên cứu **Spec2IAM** lên nhóm cộng đồng AWS Study Group. |
