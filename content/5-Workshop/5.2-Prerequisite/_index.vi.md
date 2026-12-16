---
title: "Chuẩn bị (Prerequisites)"
date: 2026-12-11
weight: 2
chapter: false
pre: " <b> 5.2. </b> "
---

## 1. Tài khoản AWS & Công cụ cần có
- Một **tài khoản AWS** có quyền khởi tạo stack CloudFormation tại vùng **ap-southeast-1 (Singapore)**.
- Một cặp khóa **EC2 Key Pair** tạo sẵn tại ap-southeast-1 (ví dụ: umtjudge-key.pem).
- Máy cá nhân có sẵn **OpenSSH (ssh, scp)**, **PowerShell 5.1+** (hoặc Bash), **Git** và **tar**.

## 2. Mã nguồn dự án & Tệp cấu hình đính kèm
Toàn bộ mã nguồn ứng dụng cùng cấu hình CloudFormation và Docker được lưu tại https://github.com/thiennguyenhonggia-umt/umtjudge-aws:

```bash
git clone https://github.com/thiennguyenhonggia-umt/umtjudge-aws.git
cd umtjudge-aws
```

| Tệp đính kèm | Mô tả |
|---|---|
| [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml) | Template AWS CloudFormation IaC khởi tạo 14 tài nguyên AWS |
| [docker-compose.aws.yml](/attachments/docker-compose.aws.yml) | Cấu hình Docker Compose chạy Production (umtjudge-app + Caddy Auto-SSL) |
| [deploy-to-ec2.ps1](/attachments/deploy-to-ec2.ps1) | Script PowerShell đóng gói mã nguồn, SQLite và testcases lên EC2 |
| [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) | Tệp nguồn sơ đồ kiến trúc Draw.io AWS4 |

## 3. Tạo EC2 Key Pair (nếu chưa có)
1. Mở **Amazon EC2 Console** tại vùng **ap-southeast-1 (Singapore)**.
2. Vào **Network & Security -> Key Pairs -> Create key pair**.
3. Đặt tên umtjudge-key, chọn **RSA** và định dạng **.pem**, tải về và bảo quản an toàn (không đẩy lên Git).

### Ảnh chụp AWS Console - EC2 Key Pair (umtjudge-key)
![EC2 Key Pair umtjudge-key tại ap-southeast-1](/images/5-Workshop/14-ec2-keypair.png)
