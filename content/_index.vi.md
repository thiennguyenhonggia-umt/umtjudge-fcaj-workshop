---
title: "Báo cáo thực tập"
date: 2026-10-26
weight: 1
chapter: false
---

# Báo Cáo Thực Tập - First Cloud AI Journey (FCAJ)

<div class="fcaj-lead">
  <strong>UMTJudge</strong> là nền tảng tổ chức thi lập trình, biên dịch và chấm bài C++17 tự động kết hợp giám sát chống gian lận thời gian thực (Live Exam Forensics), triển khai trên <strong>Amazon Web Services (ap-southeast-1, Singapore)</strong> bằng AWS CloudFormation với CDN biên và sao lưu mã hóa S3.
</div>

<div class="fcaj-kpi-grid">
  <div class="fcaj-kpi-card accent-orange">
    <div class="fcaj-kpi-val">12 Dịch vụ AWS</div>
    <div class="fcaj-kpi-lbl">14 tài nguyên CloudFormation tại ap-southeast-1</div>
  </div>
  <div class="fcaj-kpi-card accent-green">
    <div class="fcaj-kpi-val">19/19 E2E PASS</div>
    <div class="fcaj-kpi-lbl">30 request VN-SG đồng thời, p50 = 198ms</div>
  </div>
  <div class="fcaj-kpi-card accent-blue">
    <div class="fcaj-kpi-val">~$25.91 / tháng</div>
    <div class="fcaj-kpi-lbl">Giảm còn ~$8.75/tháng khi bật tắt theo lịch thi</div>
  </div>
  <div class="fcaj-kpi-card">
    <div class="fcaj-kpi-val">12 Tuần - 3 Sự kiện</div>
    <div class="fcaj-kpi-lbl">1 bài blog đã đăng, video demo thực tế 4p22s</div>
  </div>
</div>

## Thông tin sinh viên & Đề tài

| Hạng mục | Chi tiết |
|---|---|
| **Họ và tên** | Nguyễn Hồng Gia Thiên |
| **Mã số sinh viên (MSSV)** | 2605700265 |
| **Số điện thoại** | 0828687708 |
| **Email** | [thien.2605700265@st.umt.edu.vn](mailto:thien.2605700265@st.umt.edu.vn) |
| **Trường** | Trường Đại học Quản lý và Công nghệ TP.HCM (UMT) |
| **Ngành học** | Công nghệ thông tin |
| **Chương trình thực tập** | AWS First Cloud AI Journey (FCAJ) |
| **Thời gian thực tập** | 26/10/2026 - 16/12/2026 |
| **Đề tài triển khai** | UMTJudge - Hệ thống Chấm bài C++17 & Giám sát Chống gian lận Thời gian thực trên AWS (ap-southeast-1) |

## Liên kết Production, Mã nguồn & Tài nguyên đính kèm

| Tài nguyên | Liên kết trực tiếp | Ghi chú |
|---|---|---|
| **Tên miền HTTPS chính** | https://umtjudge.13-229-194-139.sslip.io | Caddy Auto-SSL Let's Encrypt TLS 1.3 và WSS |
| **CDN biên toàn cầu** | https://di62f176wx93d.cloudfront.net | Amazon CloudFront (HTTP/2, HTTP/3) và AWS Shield Standard |
| **Mã nguồn (GitHub)** | https://github.com/thiennguyenhonggia-umt/umtjudge-aws | Toàn bộ mã nguồn ứng dụng, Docker, CloudFormation IaC và CI |
| **Video Demo Production** | [Xem Video MP4 (4p22s)](/videos/Demo_UMTJudge_AWS_Full_5p.mp4) | Quay trực tiếp 4 mục tiêu chống gian lận trên AWS thực tế |
| **Tệp nguồn Hạ tầng** | [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) , [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml) | File nguồn sơ đồ Draw.io và template AWS CloudFormation |

## Tổng quan Kiến trúc Hệ thống trên AWS

![UMTJudge AWS Production Architecture](/images/5-Workshop/architecture.png)
<p class="fcaj-arch-caption">Sơ đồ kiến trúc Production hoàn chỉnh của UMTJudge gồm 12 dịch vụ AWS tại ap-southeast-1 (Singapore).</p>

## Cấu trúc Báo cáo Thực tập

| Mục | Nội dung | Tóm tắt kết quả |
|---|---|---|
| **1** | [Nhật ký công việc (Worklog Tuần 1 - Tuần 12)](1-Worklog/) | Nhật ký từng tuần và bảng công việc chi tiết từ 26/10/2026 đến 16/12/2026 |
| **2** | [Đề xuất dự án (Proposal - UMTJudge trên AWS)](2-Proposal/) | Bài toán thực tế, kiến trúc đề xuất, lộ trình, dự toán ~$25.91/tháng và quản trị rủi ro |
| **3** | [Các bài viết kỹ thuật (Blogs)](3-BlogsPosted/) | Bài viết về **Spec2IAM** (trình biên dịch Neuro-Symbolic sinh AWS IAM Policy) trên AWS Study Group |
| **4** | [Các sự kiện đã tham gia (Events)](4-EventParticipated/) | Nội dung chi tiết và 11 ảnh minh chứng thực tế từ 3 sự kiện AWS / FCAJ |
| **5** | [Workshop - Triển khai UMTJudge trên AWS](5-Workshop/) | Hướng dẫn từng bước kèm 22 ảnh AWS Console, 8 ảnh chụp hệ thống live, video 4p22s, kiểm thử E2E 19/19, tối ưu chi phí và dọn dẹp tài nguyên |
| **6** | [Tự đánh giá (Self-Evaluation)](6-Self-evaluation/) | Tự đánh giá trung thực theo 8 tiêu chí về chuyên môn, chủ động và giao tiếp |
| **7** | [Chia sẻ & Đóng góp ý kiến (Sharing and Feedback)](7-Feedback/) | Cảm nhận thực tế quá trình thực tập FCAJ và đề xuất cải tiến chương trình |
