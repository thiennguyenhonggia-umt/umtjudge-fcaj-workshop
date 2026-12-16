---
title: "Tuần 2: Amazon VPC, Security Group & Elastic IP"
date: 2026-10-31
weight: 2
chapter: false
pre: " <b> 1.2. </b> "
---

## Mục tiêu Tuần 2
- Thiết kế biên mạng và quy tắc tường lửa stateful cho HTTP, HTTPS, WebSocket và SSH quản trị.
- Cấp phát địa chỉ IPv4 tĩnh Elastic IP (`13.229.194.139`) giữ ổn định DNS khi khởi động lại EC2.
- Thiết lập khóa SSH `.pem` và tách biệt quyền truy cập quản trị.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>31/10/2026 | Tạo EC2 Key Pair `umtjudge-key` tại `ap-southeast-1` và phân quyền file khóa an toàn | Khóa `.pem` sẵn sàng cho kết nối OpenSSH |
| **Ngày 2**<br>01/11/2026 | Thiết kế Security Group `umtjudge-prod-sg` mở đúng các cổng TCP `22, 80, 443, 4000` | Chốt ma trận cổng Inbound/Outbound hợp lý |
| **Ngày 3**<br>02/11/2026 | Cấp phát Elastic IP (`13.229.194.139`) và kiểm thử gắn cố định vào ENI | Cố định IP công khai cho Origin và DNS |
| **Ngày 4**<br>03/11/2026 | Đánh giá rủi ro cổng 22 & cổng 4000 và lập lộ trình hardening (Prefix List + SSM); kiểm tra thông luồng SSH, độ trễ mạng và khả năng kết nối từng cổng tại `ap-southeast-1a` | Hoàn thành checklist tăng cường bảo mật mạng; thông suốt toàn bộ luồng mạng cơ bản |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 2
- Phân quyền chặt tệp `.pem` bằng `icacls` để OpenSSH trên Windows kết nối không báo lỗi cảnh báo khóa công khai.
- Tách biệt cổng quản trị SSH (`22`) với các cổng Web/WSS (`80, 443, 4000`) trong `umtjudge-prod-sg` và ghi nhận phương án chuyển sang SSM Session Manager.

## Tài liệu tham khảo
- Amazon VPC Security Groups - https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-groups.html
- Elastic IP Addresses - https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/elastic-ip-addresses-eip.html
- AWS Managed Prefix Lists - https://docs.aws.amazon.com/vpc/latest/userguide/managed-prefix-lists.html

## Minh chứng thực hiện

![Quy tắc Security Group umtjudge-prod-sg](/images/5-Workshop/16-vpc-security-group.png)
