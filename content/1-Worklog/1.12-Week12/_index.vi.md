---
title: "Tuần 12: Hoàn Thiện Sơ Đồ AWS4, Quay Demo 4p22 & Xuất Bản Workshop"
date: 2026-12-12
weight: 12
chapter: false
pre: " <b> 1.12. </b> "
---

## Mục tiêu Tuần 12
- Đối chiếu sơ đồ Draw.io XML khớp 100% với hạ tầng đang chạy thực tế trên AWS (dùng đúng bộ icon AWS4, tách riêng icon của Docker/OS).
- Quay video demo 4 phút 22 giây màn hình đôi Học sinh | Giáo viên trên AWS thật và chụp ảnh minh chứng từ AWS Console.
- Hoàn thiện nội dung Website Workshop song ngữ (vi/en) trên GitHub Pages cùng tệp tóm tắt dự án .md và .xml.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>12/12/2026 | Kiểm tra lại sơ đồ: tách icon container Docker khỏi icon dịch vụ AWS4, thêm khung AWS Cloud, sửa chiều mũi tên push ECR | Sơ đồ .xml & .png rõ ràng, không cắt chữ hay chồng đường |
| **Ngày 2**<br>13/12/2026 | Quay video demo 4p22 (Demo_UMTJudge_AWS_Full_5p.mp4) chạy đủ 14 kịch bản thật và dọn dữ liệu test khỏi DB Production | Video 04:22 (12.15 MB) sắc nét, DB Production sạch |
| **Ngày 3**<br>14/12/2026 | Chụp đủ 22 ảnh thật từ AWS Console (CloudFormation, EC2, EBS, CloudFront, S3, ECR, CW, SNS, SSM, IAM, Billing & Free Tier) | Lưu trữ và nhúng đủ 22 ảnh minh chứng vào báo cáo |
| **Ngày 4**<br>15/12/2026 | Dựng Website Workshop song ngữ trên Hugo Extended, đưa bài blog Spec2IAM kèm link Facebook và nhúng video demo 4p22 trực tiếp | Build thành công 68 trang EN + 67 trang VI, 0 lỗi |
| **Ngày 5**<br>16/12/2026 | Bổ sung đủ 3 sự kiện thực tế kèm 11 ảnh tham dự, sửa thẻ tiêu đề &lt;h1&gt; bị lặp trên trang con và kiểm tra toàn bộ link live | Toàn bộ các trang, ảnh và video đều chạy ổn định trên GitHub Pages |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 12
Tuần cuối tập trung hoàn thiện phần trình bày: gỡ các tệp mẫu mặc định của theme, nhúng đủ 22 ảnh AWS Console, 8 ảnh chụp demo cùng video 4p22 và cập nhật template hugo-theme-learn để chạy trên Hugo v0.172.3. Cả 3 sự kiện thực tế (11 ảnh tham dự) và toàn bộ link hai ngôn ngữ đều đã kiểm tra lại trên GitHub Pages.

## Tài liệu tham khảo
- AWS Architecture Icons - https://aws.amazon.com/architecture/icons/
- GitHub Pages Documentation - https://docs.github.com/en/pages
- Hugo Static Site Generator - https://gohugo.io/documentation/

## Minh chứng thực hiện

![Sơ đồ kiến trúc chuẩn AWS4 hoàn chỉnh](/images/5-Workshop/architecture.png)

![Trung tâm Thống kê & Báo cáo Kỳ thi thực tế trên AWS (142 bài chính thức / 198 tổng bài nộp)](/images/5-Workshop/demo-06-3d-stats-halloffame.png)
