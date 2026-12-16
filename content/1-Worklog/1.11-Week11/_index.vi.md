---
title: "Tuần 11: Rà Soát Well-Architected, E2E 19/19 & Sao Lưu WAL-Safe"
date: 2026-12-08
weight: 11
chapter: false
pre: " <b> 1.11. </b> "
---

## Mục tiêu Tuần 11
- Chạy bộ kiểm thử tự động đầu-cuối (E2E) và đo chịu tải đồng thời VN→SG chứng minh năng lực Production.
- Kiểm tra lại cơ chế sao lưu tự động & tự phục hồi (cron `02:00 UTC` WAL-safe `.backup()` + Watchdog `/api/ping` 5 phút).
- Rà soát lại hệ thống theo 6 trụ cột AWS Well-Architected (định lượng RTO/RPO, phương án mở rộng và tối ưu chi phí).

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>08/12/2026 | Chạy bộ kiểm thử tự động 19 tình huống thật qua `sslip.io` HTTPS và CloudFront CDN | Đạt `19/19 PASS (100%)` toàn hệ thống |
| **Ngày 2**<br>09/12/2026 | Chạy thử tải 30 request đồng thời từ Việt Nam tới Singapore kiểm tra độ trễ và tỷ lệ lỗi | Đạt `100%` thành công, trung vị `p50 = 198ms` |
| **Ngày 3**<br>10/12/2026 | Kiểm tra cron `02:00 UTC` sao lưu `.backup()` nguyên tử lên S3 và Watchdog 5 phút | Đã có 3 bản snapshot SQLite hợp lệ trên S3 |
| **Ngày 4**<br>11/12/2026 | Định lượng ma trận RTO/RPO (`≤5 phút` container / `~15 phút` host) và kiến trúc mở rộng Multi-AZ; đối chiếu chi phí thực tế (`~$25.91/tháng` 24/7 vs `~$8.75/tháng` theo lịch) và tự chuẩn bị 15 câu hỏi vấn đáp | Hoàn chỉnh ghi chú Reliability, Performance và bộ câu hỏi kỹ thuật |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 11
- Chạy đạt `19/19 PASS` cho bộ E2E (Custom Run `9ms`, AC `506ms`, WA `498ms`, CE `510ms`, TLE `4986ms`) và kiểm thử tải 30x (`p50 = 198ms`).
- Kiểm tra 3 bản snapshot SQLite WAL-safe nằm gọn trong `backups/` trên S3 cùng cron Watchdog `/api/ping` mỗi 5 phút hoạt động ổn định.

## Tài liệu tham khảo
- AWS Well-Architected Framework - https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html
- AWS Well-Architected Cost Optimization Pillar - https://docs.aws.amazon.com/wellarchitected/latest/cost-optimization-pillar/welcome.html

## Minh chứng thực hiện

![Các bản sao lưu SQLite nguyên tử trên S3](/images/5-Workshop/04-s3-backups.png)

![Kiểm chứng chi phí thật trên AWS Bills](/images/5-Workshop/12-aws-bills-breakdown.png)
