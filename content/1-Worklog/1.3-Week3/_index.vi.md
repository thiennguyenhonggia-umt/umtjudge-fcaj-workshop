---
title: "Tuần 3: Amazon EC2, EBS gp3 Mã Hóa & Quản Trị Linux"
date: 2026-11-04
weight: 3
chapter: false
pre: " <b> 1.3. </b> "
---

## Mục tiêu Tuần 3
- Chọn đúng cấu hình EC2 t3.small (2 vCPU burstable, 2 GB RAM + 2 GB Swap) cho Node.js và biên dịch g++ 12.2.0.
- Cấu hình ổ đĩa EBS gp3 30 GB mã hóa AES-256 (3,000 IOPS / 125 MB/s, DeleteOnTermination: false).
- Kiểm chứng khởi tạo Ubuntu 24.04 LTS tự động và bảo mật metadata IMDSv2.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>04/11/2026 | So sánh t3.micro và t3.small khi biên dịch g++; chốt t3.small + 2 GB Swap | Loại bỏ hoàn toàn lỗi thiếu RAM (OOM) |
| **Ngày 2**<br>05/11/2026 | Đối chiếu gp2 (90 IOPS ở 30 GB) với gp3 (3,000 IOPS cố định, giá rẻ hơn ~20%) | Chọn 30 GB EBS gp3 bật mã hóa AES-256 |
| **Ngày 3**<br>06/11/2026 | Tạo cấu trúc /opt/umtjudge và cấu hình DeleteOnTermination: false | Bảo vệ dữ liệu không mất khi terminate EC2 |
| **Ngày 4**<br>07/11/2026 | Tự động cài đặt Docker Engine & Compose Plugin bằng UserData trên Ubuntu 24.04; kiểm chứng lấy token IMDSv2, xác nhận AZ ap-southeast-1a, RAM (884Mi/1.9Gi) và đĩa (31%) | Docker chạy ổn định ngay khi khởi động; xác minh máy chủ sẵn sàng cho Docker workload |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 3
Lúc đầu chạy npm ci và biên dịch g++ 12.2.0 liên tiếp trên máy t3.small 2 GB RAM khá dễ chạm ngưỡng, nên mình tạo thêm /swapfile 2 GB trên Ubuntu 24.04 LTS để ổn định hơn. Ổ EBS gp3 30 GB được bật cả Encrypted: true và DeleteOnTermination: false nhằm giữ dữ liệu DB/testcase an toàn và giữ mức 3,000 IOPS ổn định.

## Tài liệu tham khảo
- Amazon EC2 t3 Instances - https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/burstable-performance-instances.html
- Amazon EBS gp3 Volumes - https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volume-types.html
- Use IMDSv2 - https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-service.html

## Minh chứng thực hiện

![EC2 Instance umtjudge-prod-ec2 đang chạy](/images/5-Workshop/02-ec2-instance.png)

![Ổ đĩa EBS gp3 30 GiB mã hóa AES-256](/images/5-Workshop/17-ebs-gp3-encrypted.png)
