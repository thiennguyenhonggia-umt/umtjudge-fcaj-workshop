---
title: "Workshop"
date: 2026-12-10
weight: 5
chapter: false
pre: " <b> 5. </b> "
---

## Triển Khai UMTJudge: Hệ Thống Chấm Bài C++17 & Chống Gian Lận Thời Gian Thực Trên AWS

#### Tổng quan

Trong bài Workshop thực hành này, bạn sẽ từng bước dựng hạ tầng, triển khai container, cấu hình CDN/HTTPS, kích hoạt giám sát & sao lưu mã hóa và kiểm thử hoàn chỉnh **UMTJudge** trên **12 dịch vụ AWS (14 tài nguyên quản lý bằng CloudFormation)** tại vùng ap-southeast-1 (Singapore).

| Tài nguyên | Liên kết / Tệp đính kèm |
|---|---|
| **Link Production HTTPS (Caddy Auto-SSL + WSS)** | https://umtjudge.13-229-194-139.sslip.io |
| **Link Global Edge CDN (Amazon CloudFront HTTP/2 & HTTP/3)** | https://di62f176wx93d.cloudfront.net |
| **Tệp nguồn đính kèm** | [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) , [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml) , [docker-compose.aws.yml](/attachments/docker-compose.aws.yml) , [deploy-to-ec2.ps1](/attachments/deploy-to-ec2.ps1) |

![Kiến trúc Production AWS của UMTJudge](/images/5-Workshop/architecture.png)

#### Nội dung thực hành
1. [Tổng quan Workshop & Đối chiếu 6 Trụ cột Well-Architected](5.1-Workshop-overview/)
2. [Chuẩn bị (Prerequisites & Tệp đính kèm)](5.2-Prerequisite/)
3. [Triển khai 14 Tài nguyên AWS bằng CloudFormation](5.3-Deploy-Infrastructure/)
4. [Triển khai Docker, Amazon ECR, CloudFront CDN & Sao lưu S3](5.4-Deploy-App-and-CDN/)
5. [Giám sát CloudWatch, Kiểm thử E2E (19/19 PASS), Demo & Tối ưu Chi phí](5.5-Observability-Testing-and-Cost/)
6. [Dọn dẹp tài nguyên AWS (Clean-up)](5.6-Cleanup/)
