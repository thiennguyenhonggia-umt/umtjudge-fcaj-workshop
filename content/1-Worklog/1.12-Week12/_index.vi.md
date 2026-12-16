---
title: "Tuần 12: Hoàn Thiện Sơ Đồ AWS4, Quay Demo 4p22 & Xuất Bản Workshop"
date: 2026-12-12
weight: 12
chapter: false
pre: " <b> 1.12. </b> "
---

## Mục tiêu Tuần 12
- Chuẩn hóa sơ đồ Draw.io XML khớp 100% với Production thực tế (đúng icon AWS4, không gán nhầm icon dịch vụ).
- Quay video demo 4 phút 22 giây màn hình đôi Học sinh|Giáo viên trên AWS thật và chụp đủ 10 ảnh AWS Console.
- Biên dịch, kiểm tra sạch lỗi trừ điểm cho Website Workshop song ngữ (`vi`/`en`) và bộ nộp cổng FCAJ.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>12/12/2026 | Rà soát sơ đồ theo barem: tách icon phần mềm Docker khỏi icon AWS4, thêm khung `AWS Cloud`, sửa chiều `push ECR` | Sơ đồ `.xml` & `.png` chuẩn xác 100%, không chồng chéo |
| **Ngày 2**<br>13/12/2026 | Quay video demo 4p22 (`Demo_UMTJudge_AWS_Full_5p.mp4`) đủ 14 phân cảnh và dọn sạch dữ liệu quay thử | Video `04:22` sắc nét, DB Production sạch 100% |
| **Ngày 3**<br>14/12/2026 | Chụp 10 ảnh thật từ AWS Console (CloudFormation, EC2, CloudFront, S3, ECR, CW, SNS, SSM, IAM) | Đủ 100% minh chứng AWS Console chống trừ 0.3đ |
| **Ngày 4**<br>15/12/2026 | Dựng Website Workshop song ngữ trên Hugo Extended, tích hợp bài blog thật `Spec2IAM` kèm link Facebook | Build thành công `68` trang EN + `67` trang VI, `0` lỗi |
| **Ngày 5**<br>16/12/2026 | Đối chiếu bảng trừ điểm `/scoring/deductions`: sửa lặp `<h1>`, làm dày 12 tuần Worklog & rà lại tệp nộp | Sẵn sàng nộp cổng FCAJ & GitHub Pages/Vercel |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 12
- Gỡ bỏ nội dung mẫu cũ, bổ sung 10 ảnh thật AWS Console, gắn bài blog thật `Spec2IAM` và sửa theme chạy sạch trên Hugo `v0.172.3`.
- Hoàn thành video demo màn hình đôi 4p22 (`Demo_UMTJudge_AWS_Full_5p.mp4`), dọn sạch dữ liệu demo trên DB Production và rà soát đủ quy định FCAJ.

## Tài liệu tham khảo
- AWS Architecture Icons - https://aws.amazon.com/architecture/icons/
- FCAJ Workshop & Deductions Rules - https://hcm-rules.awsfcaj.com/scoring/deductions
- Hugo Static Site Generator - https://gohugo.io/documentation/

## Minh chứng thực hiện

![Sơ đồ kiến trúc chuẩn AWS4 hoàn chỉnh](/images/5-Workshop/architecture.png)

![Bảng Vàng 3D và Biểu đồ phân bố điểm 3D](/images/5-Workshop/demo-06-3d-stats-halloffame.png)
