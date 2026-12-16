---
title: "Deploy App, ECR, CloudFront & S3"
date: 2026-12-13
weight: 4
chapter: false
pre: " <b> 5.4. </b> "
---

## Step 1: 1-Click Application & Data Deployment to EC2

From the project root on Windows PowerShell, execute [deploy-to-ec2.ps1](/attachments/deploy-to-ec2.ps1) to bundle the source code, checkpoint and sync the SQLite WAL database + 2,969 testcase files + PDF uploads, build the multi-stage Docker image (`Node 22 + React 19 + GNU g++ 12.2.0`), and start `caddy:2-alpine` with automatic Let's Encrypt HTTPS for `umtjudge.13-229-194-139.sslip.io`:

```powershell
.\deploy\aws\deploy-to-ec2.ps1 `
  -HostIp 13.229.194.139 `
  -KeyPath C:\Users\Thiennguyen\Downloads\umtjudge-key.pem `
  -Domain umtjudge.13-229-194-139.sslip.io
```

Verify running healthy containers on EC2:
```bash
docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"
# umtjudge_caddy   caddy:2-alpine   Up (healthy)   0.0.0.0:80->80/tcp, 0.0.0.0:443->443/tcp, 443/udp
# umtjudge_app     aws-app          Up (healthy)   0.0.0.0:4000->4000/tcp
```

## Step 2: Push Versioned Container Images to Amazon ECR (`ScanOnPush`)

Authenticate Docker with **Amazon ECR** using EC2's IAM Role (zero static keys) and push versioned images (`1.9.0` & `latest`). Amazon ECR automatically scans images for vulnerabilities (`ScanOnPush: true`) and enforces the lifecycle rule keeping the 5 latest images:

```bash
REPO="049986643022.dkr.ecr.ap-southeast-1.amazonaws.com/umtjudge-app"
aws ecr get-login-password --region ap-southeast-1 | docker login --username AWS --password-stdin "$REPO"
docker tag aws-app:latest "$REPO:1.9.0"
docker tag aws-app:latest "$REPO:latest"
docker push "$REPO:1.9.0" && docker push "$REPO:latest"
```

### AWS Console Verification - Amazon ECR Private Repository
![Amazon ECR Private Repository umtjudge-app](/images/5-Workshop/05-ecr-repository.png)

## Step 3: Verify Amazon CloudFront Global Edge CDN & AWS Shield Standard

Open **Amazon CloudFront Console → Distributions** and verify distribution `E25KKW7LMYN62D` (`di62f176wx93d.cloudfront.net`) is **Enabled**, supporting **HTTP/2 & HTTP/3**, **TLS 1.3** (`redirect-to-https`), **AWS Shield Standard** DDoS protection, and managed policies `CachingDisabled` + `AllViewer` so authenticated REST API and Socket.IO WebSocket streams operate cleanly in real time:

![Amazon CloudFront Distribution E25KKW7LMYN62D](/images/5-Workshop/03-cloudfront-cdn.png)

![CloudFront Distribution Behaviors Redirect HTTPS CachingDisabled AllViewer](/images/5-Workshop/21-cloudfront-behaviors.png)

## Step 4: Configure Atomic WAL-Safe S3 Backups (`02:00 UTC` Daily)

On EC2, `/etc/cron.d/umtjudge-sqlite-backup` dynamically reads the bucket name from **SSM Parameter Store**, executes an atomic online SQLite `.backup()`, and uploads encrypted snapshots (`--sse AES256`) to **Amazon S3** alongside synced `storage/testcases/` (`2,972` total objects, `~197.4 MB`):

```bash
0 2 * * * root BUCKET=$(/usr/local/bin/aws ssm get-parameter --region ap-southeast-1 --name /umtjudge/prod/backup-bucket --query Parameter.Value --output text) && TS=$(date +\%Y\%m\%d_\%H\%M) && docker exec umtjudge_app node -e "const D=require('better-sqlite3');new D('/app/data/schooljudge.db',{readonly:true}).backup('/app/data/backups/schooljudge_cron_${TS}.db');" && /usr/local/bin/aws s3 cp "/opt/umtjudge/data/backups/schooljudge_cron_${TS}.db" "s3://${BUCKET}/backups/schooljudge_cron_${TS}.db" --sse AES256 >> /var/log/umtjudge-backup.log 2>&1 && ls -1t /opt/umtjudge/data/backups/schooljudge_cron_*.db | tail -n +15 | xargs -r rm -f
```

### AWS Console Verification - Amazon S3 Encrypted Backups (`AES-256` + Versioning)
![Amazon S3 Backup Bucket umtjudge-backups](/images/5-Workshop/04-s3-backups.png)

### AWS Console Verification - S3 Versioning, SSE-S3 AES-256, Block Public Access (4/4) & 30-Day Lifecycle
![Amazon S3 Bucket Versioning Enabled](/images/5-Workshop/18a-s3-versioning.png)

![Amazon S3 Default Encryption SSE-S3 AES-256](/images/5-Workshop/18b-s3-default-encryption.png)

![Amazon S3 Block All Public Access 4/4 On](/images/5-Workshop/19-s3-block-public-access.png)

![Amazon S3 Lifecycle Rule ExpireOldBackupsAfter30Days](/images/5-Workshop/20-s3-lifecycle-rule.png)
