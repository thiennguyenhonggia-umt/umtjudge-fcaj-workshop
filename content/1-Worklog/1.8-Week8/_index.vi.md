---
title: "Tuần 8: Giám Sát CloudWatch Logs, Alarms, SNS & SSM Parameter Store"
date: 2026-11-25
weight: 8
chapter: false
pre: " <b> 1.8. </b> "
---

## Mục tiêu Tuần 8
- Tập trung nhật ký vận hành về CloudWatch Logs (`/umtjudge/prod/app`, lưu 14 ngày) theo quyền IAM write-only.
- Kết nối cảnh báo CloudWatch Alarms (`HighCPU > 80%`, `StatusCheckFailed > 0`) tới Amazon SNS (`umtjudge-prod-alerts`).
- Quản lý tham số tập trung qua AWS SSM Parameter Store để loại bỏ cấu hình ghi cứng.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>25/11/2026 | Tạo Log Group `/umtjudge/prod/app` (14 ngày) và stream `ec2-i-014928a180ca1d165` | Khởi tạo luồng thu thập nhật ký tập trung |
| **Ngày 2**<br>26/11/2026 | Cài script `umtjudge-cw-ship.sh` chạy mỗi 5 phút đẩy health, RAM, đĩa & log container | Xác nhận CloudWatch tiếp nhận log định kỳ thành công |
| **Ngày 3**<br>27/11/2026 | Kiểm chứng tính bất biến log kiểm toán (`GetLogEvents` bị từ chối `AccessDeniedException` từ EC2) | Chống sửa/xóa lịch sử log nếu máy chủ bị xâm nhập |
| **Ngày 4**<br>28/11/2026 | Cài đặt `HighCPU` (>80%/5p) và `StatusCheckFailed` (>0/2p) nối về SNS `umtjudge-prod-alerts` | Hai cảnh báo đạt trạng thái `OK` sẵn sàng kích hoạt |
| **Ngày 5**<br>29/11/2026 | Cấu hình `/umtjudge/prod/backup-bucket` & `/public-ip` trong SSM để cron đọc động | Không còn hardcode tên bucket/IP trong script |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 8
- Kiểm thử thực tế trên EC2: `logs:PutLogEvents` đẩy log thành công còn `logs:GetLogEvents` bị chặn `AccessDeniedException` (chống xóa dấu vết log).
- Gắn `/usr/local/bin/umtjudge-cw-ship.sh` và cron sao lưu đọc động tham số `/umtjudge/prod/backup-bucket` từ SSM Parameter Store.

## Tài liệu tham khảo
- Amazon CloudWatch Logs - https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/WhatIsCloudWatchLogs.html
- Amazon CloudWatch Alarms - https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/AlarmThatSendsEmail.html
- AWS SSM Parameter Store - https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-parameter-store.html

## Minh chứng thực hiện

![Luồng log CloudWatch /umtjudge/prod/app](/images/5-Workshop/06-cloudwatch-logs.png)

![Hai cảnh báo CloudWatch trạng thái OK](/images/5-Workshop/07-cloudwatch-alarms.png)

![Tham số tập trung SSM Parameter Store](/images/5-Workshop/09-ssm-parameters.png)
