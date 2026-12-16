---
title: "Tuần 7: Amazon CloudFront, AWS Shield Std & Caddy Auto-SSL"
date: 2026-11-21
weight: 7
chapter: false
pre: " <b> 1.7. </b> "
---

## Mục tiêu Tuần 7
- Cấu hình CDN HTTPS biên toàn cầu (HTTP/2 & HTTP/3) kết hợp bảo vệ DDoS AWS Shield Standard.
- Đảm bảo API động, header Bearer Token và WebSocket Socket.IO đi thẳng không bị cache nhầm qua CachingDisabled + AllViewer.
- Cấu hình chứng chỉ TLS 1.3 Let's Encrypt tự động gia hạn bằng Caddy cho umtjudge.13-229-194-139.sslip.io.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>21/11/2026 | Khởi tạo CloudFront E25KKW7LMYN62D (PriceClass_200, http2and3, ép HTTPS, nén Gzip/Brotli) | Tên miền CDN di62f176wx93d.cloudfront.net hoạt động |
| **Ngày 2**<br>22/11/2026 | Gắn CachingDisabled + AllViewer giữ nguyên header xác thực và WebSocket upgrade | Đăng nhập và phòng thi WSS chạy mượt qua CDN |
| **Ngày 3**<br>23/11/2026 | Cấu hình Caddy Auto-SSL cho umtjudge.13-229-194-139.sslip.io proxy :443 -> app:4000 | Cấp chứng chỉ Let's Encrypt TLS 1.3 hợp lệ |
| **Ngày 4**<br>24/11/2026 | Kiểm tra lớp bảo vệ AWS Shield Standard và đo độ trễ phản hồi cả 2 URL HTTPS (51ms / 182ms); lập phương án hardening nâng cao (ACM + Managed Prefix List khóa cổng 4000 trên SG) | Cả 2 đường vào HTTPS ổn định và bảo mật; sẵn sàng áp dụng cho kỳ thi quy mô lớn |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 7
Khi dùng cấu hình cache mặc định, CloudFront làm mất header Bearer Token và ngắt kết nối WebSocket, nên mình chuyển sang cặp Managed Policy CachingDisabled + AllViewer để đi thẳng về EC2. Song song đó, container caddy:2-alpine tự xin chứng chỉ TLS 1.3 Let's Encrypt cho tên miền umtjudge.13-229-194-139.sslip.io để sử dụng dự phòng khi cần.

## Tài liệu tham khảo
- Amazon CloudFront Cache Policies - https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/using-managed-cache-policies.html
- AWS Shield Standard - https://docs.aws.amazon.com/waf/latest/developerguide/ddos-overview.html
- Caddy Automatic HTTPS - https://caddyserver.com/docs/automatic-https

## Minh chứng thực hiện

![Bản phân phối CloudFront E25KKW7LMYN62D](/images/5-Workshop/03-cloudfront-cdn.png)

![Cấu hình Behaviors của CloudFront](/images/5-Workshop/21-cloudfront-behaviors.png)
