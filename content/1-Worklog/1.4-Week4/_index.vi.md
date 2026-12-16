---
title: "Tuần 4: Amazon S3 Mã Hóa, Versioning & Vòng Đời Dữ Liệu"
date: 2026-11-08
weight: 4
chapter: false
pre: " <b> 1.4. </b> "
---

## Mục tiêu Tuần 4
- Xây dựng tầng sao lưu bền vững ngoài máy chủ trên Amazon S3 (độ bền 11 số 9 đa AZ).
- Áp dụng bảo mật chặt: mã hóa mặc định SSE-S3 AES-256, Versioning và chặn truy cập công khai 4/4.
- Tối ưu chi phí lưu trữ bằng quy tắc tự xóa sau 30 ngày và xóa phiên bản cũ sau 14 ngày.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>08/11/2026 | Thiết kế quy tắc đặt tên S3 bucket sao lưu và bật `DeletionPolicy: Retain` | Bảo toàn bucket ngay cả khi xóa stack |
| **Ngày 2**<br>09/11/2026 | Kích hoạt mã hóa `AES256` mặc định và bật đủ 4 cờ chặn Public Access | Khóa 100% truy cập trái phép từ Internet |
| **Ngày 3**<br>10/11/2026 | Bật Versioning và cấu hình Lifecycle (30 ngày hết hạn / 14 ngày bản cũ) | Khống chế chi phí S3 ở mức <$0.01/tháng |
| **Ngày 4**<br>11/11/2026 | Viết IAM Policy giới hạn quyền `s3:PutObject/GetObject/ListBucket` đúng ARN bucket | Đạt chuẩn Least-Privilege cho tác vụ sao lưu |
| **Ngày 5**<br>12/11/2026 | Chạy thử đồng bộ `storage/testcases/` và `uploads/` lên S3, kiểm tra metadata AES-256 | Xác nhận đồng bộ đủ 2,969 tệp an toàn |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 4
- Kiểm tra đủ 4 thiết lập Block Public Access trên S3 và bật mã hóa mặc định SSE-S3 AES-256 cho mọi object tải lên.
- Cấu hình Lifecycle xóa bản sao lưu quá 30 ngày và bản cũ sau 14 ngày để giữ dung lượng S3 ổn định dưới mức tốn phí đáng kể.

## Tài liệu tham khảo
- Amazon S3 Encryption - https://docs.aws.amazon.com/AmazonS3/latest/userguide/default-bucket-encryption.html
- Amazon S3 Lifecycle - https://docs.aws.amazon.com/AmazonS3/latest/userguide/object-lifecycle-mgmt.html
- Block Public Access - https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html

## Minh chứng thực hiện

![Amazon S3 bật Versioning](/images/5-Workshop/18a-s3-versioning.png)

![Amazon S3 mã hóa mặc định SSE-S3 AES-256](/images/5-Workshop/18b-s3-default-encryption.png)

![Amazon S3 chặn công khai 4/4](/images/5-Workshop/19-s3-block-public-access.png)
