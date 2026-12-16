---
title: "Tuần 5: Đóng Gói Docker Multi-Stage & Kho Chứa Amazon ECR"
date: 2026-11-13
weight: 5
chapter: false
pre: " <b> 1.5. </b> "
---

## Mục tiêu Tuần 5
- Đóng gói frontend, backend và trình biên dịch C++17 vào image gọn nhẹ qua Dockerfile multi-stage.
- Tạo kho chứa riêng tư Amazon ECR umtjudge-app bật quét lỗ hổng tự động ScanOnPush: true.
- Đánh phiên bản image (1.9.0, latest) và đặt quy tắc giữ 5 bản mới nhất phục vụ rollback.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>13/11/2026 | Sửa lỗi Dockerfile Tầng 1 (vite.config.\*, --ignore-scripts) và build native better-sqlite3 ở Tầng 2 | Build Docker image thành công không lỗi |
| **Ngày 2**<br>14/11/2026 | Viết docker-compose.aws.yml chạy umtjudge_app (:4000) và caddy:2-alpine (~12 MB) | Container đạt trạng thái Up (healthy) |
| **Ngày 3**<br>15/11/2026 | Tạo kho Amazon ECR umtjudge-app bật ScanOnPush: true và giữ 5 image gần nhất | Kiểm soát dung lượng và quét lỗ hổng CVE tự động |
| **Ngày 4**<br>16/11/2026 | Đăng nhập ECR bằng IAM Role (không Access Key) và đẩy tag 1.9.0 + latest; ghi chép quy trình rollback về phiên bản image cũ từ ECR khi cần | Image lưu trữ và kiểm tra CVE thành công trên ECR; sẵn sàng phục hồi phiên bản trong vài phút |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 5
Bản build Docker đầu tiên gặp lỗi ở Tầng 1 do repo dùng vite.config.mjs chứ không phải .ts, nên mình sửa Dockerfile copy theo mẫu vite.config.\* và thêm --ignore-scripts để bỏ qua bước biên dịch native sớm. Sang Tầng 2 vẫn giữ nguyên g++ và python3 để build better-sqlite3 trực tiếp trên Linux trước khi đẩy tag 1.9.0 lên ECR có bật ScanOnPush: true.

## Tài liệu tham khảo
- Amazon ECR Image Scanning - https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning.html
- Amazon ECR Lifecycle Policies - https://docs.aws.amazon.com/AmazonECR/latest/userguide/LifecyclePolicies.html

## Minh chứng thực hiện

![Kho Docker Amazon ECR umtjudge-app](/images/5-Workshop/05-ecr-repository.png)
