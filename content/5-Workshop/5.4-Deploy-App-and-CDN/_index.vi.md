---
title: "Triển khai App, ECR, CloudFront & S3"
date: 2026-12-13
weight: 4
chapter: false
pre: " <b> 5.4. </b> "
---

## Bước 1: Triển khai Mã nguồn & Dữ liệu 1 Lệnh lên EC2

Từ thư mục gốc dự án trên Windows PowerShell, chạy [deploy-to-ec2.ps1](/attachments/deploy-to-ec2.ps1) để đóng gói mã nguồn, checkpoint & đồng bộ cơ sở dữ liệu SQLite WAL + 2,969 file testcases + PDF đề bài, build Docker multi-stage (`Node 22 + React 19 + GNU g++ 12.2.0`) và bật `caddy:2-alpine` tự cấp HTTPS Let's Encrypt cho `umtjudge.13-229-194-139.sslip.io`:

```powershell
.\deploy\aws\deploy-to-ec2.ps1 `
  -HostIp 13.229.194.139 `
  -KeyPath C:\Users\Thiennguyen\Downloads\umtjudge-key.pem `
  -Domain umtjudge.13-229-194-139.sslip.io
```

Kiểm tra các container khỏe mạnh trên EC2:
```bash
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"
# umtjudge_caddy   caddy:2-alpine   Up (healthy)   0.0.0.0:80->80/tcp, 0.0.0.0:443->443/tcp, 443/udp
# umtjudge_app     aws-app          Up (healthy)   0.0.0.0:4000->4000/tcp
```

## Bước 2: Đẩy Docker Image có Phiên bản lên Amazon ECR (`ScanOnPush`)

Đăng nhập **Amazon ECR** bằng IAM Role của EC2 (không cần Access Key tĩnh) và đẩy image gắn thẻ `1.9.0` & `latest`. ECR tự động quét lỗ hổng CVE (`ScanOnPush: true`) và tự xóa chỉ giữ 5 bản mới nhất:

```bash
REPO="049986643022.dkr.ecr.ap-southeast-1.amazonaws.com/umtjudge-app"
aws ecr get-login-password --region ap-southeast-1 | docker login --username AWS --password-stdin "$REPO"
docker tag aws-app:latest "$REPO:1.9.0"
docker tag aws-app:latest "$REPO:latest"
docker push "$REPO:1.9.0" && docker push "$REPO:latest"
```

### Ảnh chụp AWS Console - Kho chứa Amazon ECR `umtjudge-app`
![Amazon ECR Private Repository umtjudge-app](/images/5-Workshop/05-ecr-repository.png)

## Bước 3: Kiểm chứng Amazon CloudFront CDN & AWS Shield Standard

Mở **Amazon CloudFront Console → Distributions** kiểm tra bản phân phối `E25KKW7LMYN62D` (`di62f176wx93d.cloudfront.net`) đang **Enabled**, bật **HTTP/2 & HTTP/3**, **TLS 1.3** (`redirect-to-https`), bảo vệ DDoS **AWS Shield Standard** và dùng chính sách `CachingDisabled` + `AllViewer` cho phép REST API xác thực & Socket.IO WebSocket hoạt động mượt mà theo thời gian thực:

![Amazon CloudFront Distribution E25KKW7LMYN62D](/images/5-Workshop/03-cloudfront-cdn.png)

![CloudFront Distribution Behaviors Redirect HTTPS CachingDisabled AllViewer](/images/5-Workshop/21-cloudfront-behaviors.png)

## Bước 4: Cấu hình Sao lưu S3 Nguyên Tử WAL-Safe (`02:00 UTC` Hàng Ngày)

Trên EC2, `/etc/cron.d/umtjudge-sqlite-backup` đọc động tên bucket từ **SSM Parameter Store**, chạy sao lưu nguyên tử SQLite `.backup()` và đẩy bản mã hóa `--sse AES256` lên **Amazon S3** cùng toàn bộ thư mục `storage/testcases/` (tổng `2,972` đối tượng, `~197.4 MB`):

```bash
0 2 * * * root BUCKET=$(/usr/local/bin/aws ssm get-parameter --region ap-southeast-1 --name /umtjudge/prod/backup-bucket --query Parameter.Value --output text) && TS=$(date +\%Y\%m\%d_\%H\%M) && docker exec umtjudge_app node -e "const D=require('better-sqlite3');new D('/app/data/schooljudge.db',{readonly:true}).backup('/app/data/backups/schooljudge_cron_${TS}.db');" && /usr/local/bin/aws s3 cp "/opt/umtjudge/data/backups/schooljudge_cron_${TS}.db" "s3://${BUCKET}/backups/schooljudge_cron_${TS}.db" --sse AES256 >> /var/log/umtjudge-backup.log 2>&1 && ls -1t /opt/umtjudge/data/backups/schooljudge_cron_*.db | tail -n +15 | xargs -r rm -f
```

### Ảnh chụp AWS Console - Kho sao lưu Amazon S3 (`AES-256` + Versioning)
![Amazon S3 Backup Bucket umtjudge-backups](/images/5-Workshop/04-s3-backups.png)

### Ảnh chụp AWS Console - S3 Versioning, SSE-S3 AES-256, Chặn Công Khai (4/4) & Lifecycle 30 Ngày
![Amazon S3 Bucket Versioning Enabled](/images/5-Workshop/18a-s3-versioning.png)

![Amazon S3 Mã hóa mặc định SSE-S3 AES-256](/images/5-Workshop/18b-s3-default-encryption.png)

![Amazon S3 Block All Public Access 4/4 On](/images/5-Workshop/19-s3-block-public-access.png)

![Amazon S3 Lifecycle Rule ExpireOldBackupsAfter30Days](/images/5-Workshop/20-s3-lifecycle-rule.png)
