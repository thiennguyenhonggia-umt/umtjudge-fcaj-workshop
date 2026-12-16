---
title: "Tuần 10: Kiểm Chứng 4 Mục Tiêu Chống Gian Lận Trên AWS"
date: 2026-12-04
weight: 10
chapter: false
pre: " <b> 1.10. </b> "
---

## Mục tiêu Tuần 10
- Kiểm chứng đủ 4 mục tiêu chống gian lận chính chạy thực tế qua HTTPS & WSS trên AWS EC2 + CloudFront.
- Xác nhận đồng bộ cảnh báo thời gian thực trên Live Monitor của Giám thị và cô lập Hidden Testcase.
- Kiểm thử toàn bộ trạng thái chấm C++17 (`AC`, `WA`, `CE`, `TLE`) ngay trên container Production.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>04/12/2026 | Kiểm chứng Mục tiêu 1: Heartbeat từ máy chủ bắt rớt mạng/Reboot & kết nối lại (`33ms`) | Live Monitor bật cảnh báo cần chú ý tức thì |
| **Ngày 2**<br>05/12/2026 | Kiểm chứng Mục tiêu 2: IP Subnet Guard chặn IP ngoài dải cho phép (`403 IP_NOT_ALLOWED`) | Ngăn chặn kết nối 4G/VPN ngoài phòng thi (`104ms`) |
| **Ngày 3**<br>06/12/2026 | Kiểm chứng Mục tiêu 3: Dán mã dị thường (`>150` ký tự / `>15` dòng), rời tab & quét đạo văn 3-gram | Bật viền đỏ Live Monitor & mở khung so sánh 2 bên |
| **Ngày 4**<br>07/12/2026 | Kiểm chứng Mục tiêu 4: Khóa bài tức thì `0 giây` (`29ms`), đóng cổng `HTTP 403` & banner cứu hộ; kiểm thử C++17 Sandbox: Custom Run (`9ms`), `AC` (`506ms`), `WA` (`498ms`), `CE` (`510ms`), `TLE` (`4986ms`) | Rút ngắn thu bài từ 90 phút xuống 0 giây; mọi trạng thái chấm hoạt động chính xác & bảo mật đề |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 10
- Kiểm chứng trực tiếp các sự kiện Socket.IO WSS cho Mục tiêu 1 (`33ms` ngắt/nối lại) và Mục tiêu 3 (dán >150 ký tự, rời cửa sổ hiện ngay trên Live Monitor).
- Xác nhận Mục tiêu 2 (`HTTP 403 IP_NOT_ALLOWED`) và Mục tiêu 4 (khóa bài 0 giây trong `29ms` + đóng cổng nộp bài `403`) trên môi trường AWS thật.

## Tài liệu tham khảo
- Socket.IO Documentation - https://socket.io/docs/v4/
- GNU GCC C++ Standards - https://gcc.gnu.org/projects/cxx-status.html

## Minh chứng thực hiện

![Kiểm chứng Heartbeat bắt Reboot trên AWS](/images/5-Workshop/demo-07-heartbeat-reboot.png)

![Cảnh báo dán mã dị thường trên Live Monitor](/images/5-Workshop/demo-08-paste-burst-alert.png)
