---
title: "Tuần 9: Di Chuyển Dữ Liệu & Đồng Bộ Testcase Local / AWS / S3"
date: 2026-11-30
weight: 9
chapter: false
pre: " <b> 1.9. </b> "
---

## Mục tiêu Tuần 9
- Tìm và sửa dứt điểm lỗi khác biệt dấu phân cách đường dẫn Windows/Linux khiến testcase bị (Trống).
- Ngăn ngừa lỗi SQLITE_CORRUPT khi chuyển SQLite bằng wal_checkpoint(TRUNCATE) và dọn tệp -wal/-shm cũ.
- Đạt đồng bộ dữ liệu 100% giữa máy Local, EC2 EBS gp3 và kho sao lưu Amazon S3.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>30/11/2026 | Truy vết lỗi (Trống) khi xem testcase trên AWS; phát hiện đường dẫn \\ Windows trong DB | Xác định đúng nguyên nhân gốc tại problems.cjs |
| **Ngày 2**<br>01/12/2026 | Vá hàm resolveTestcasePath & setProblemTestCases trong problems.cjs đổi dấu \\ sang / | Sửa dứt điểm lỗi đọc testcase giữa Windows và Linux |
| **Ngày 3**<br>02/12/2026 | Khắc phục lỗi EPIPE khi chạy g++ sinh output chuẩn và bổ sung đủ test cho Topic-6 & Roadmap | Hoàn tất 225/248 bài tập có 1,475 testcases |
| **Ngày 4**<br>03/12/2026 | Bổ sung checkpoint SQLite sạch và xóa -wal/-shm thừa trong deploy-to-ec2.ps1; đồng bộ đủ 2,969 file .inp/.out lên EC2 và S3; đối chiếu 35u / 248p / 21c / 189s | Truyền tải DB giữa Windows và Linux an toàn tuyệt đối; xác nhận đồng bộ 100% Local / EC2 / S3 |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 9
Lỗi hiển thị (Trống) khi mở testcase trên Linux xuất phát từ dấu \\ của Windows lưu sẵn trong schooljudge.db, sau khi đổi sang / ở problems.cjs thì 225 bài tập đọc bình thường. Riêng trình sinh output cho bài PS6_ON_2 hết lỗi EPIPE nhờ truyền stdin qua file descriptor, và trước khi đẩy DB lên EC2 mình chạy checkpoint WAL rồi xóa -wal/-shm cũ.

## Tài liệu tham khảo
- SQLite Write-Ahead Logging - https://www.sqlite.org/wal.html
- better-sqlite3 Online Backup API - https://github.com/WiseLibs/better-sqlite3/blob/master/docs/api.md#backupdestination-options---promise

## Minh chứng thực hiện

![Xác minh tệp INP và OUT thật trên AWS](/images/5-Workshop/demo-02-testcase-inp-out.png)
