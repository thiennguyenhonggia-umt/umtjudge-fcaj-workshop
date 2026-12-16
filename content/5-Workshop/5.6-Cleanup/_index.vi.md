---
title: "Dọn dẹp tài nguyên"
date: 2026-12-16
weight: 6
chapter: false
pre: " <b> 5.6. </b> "
---

## Dọn Dẹp Tài Nguyên AWS (Clean-Up)

Để tránh phát sinh chi phí AWS sau khi hoàn tất đánh giá và bảo vệ, thực hiện dọn dẹp theo đúng thứ tự sau:

### Bước 1: Xóa Stack CloudFormation (`umtjudge-prod`)
1. Mở **AWS CloudFormation Console** tại vùng **`ap-southeast-1` (Singapore)**.
2. Chọn stack **`umtjudge-prod`** → nhấn **Delete**.
3. CloudFormation sẽ tự động xóa sạch:
 - Máy chủ Amazon EC2 (`i-014928a180ca1d165`), Elastic IP (`13.229.194.139`) và Security Group (`umtjudge-prod-sg`).
 - Bản phân phối Amazon CloudFront (`E25KKW7LMYN62D`).
 - Kho Amazon ECR (`umtjudge-app`), CloudWatch Log Group & Alarms, SNS Topic, SSM Parameters và IAM Role/Instance Profile.

![CloudFormation Stack umtjudge-prod cần xóa](/images/5-Workshop/01-cloudformation-stack.png)

### Bước 2: Xóa 2 Tài nguyên Lưu trữ Được Bảo vệ (`Retain`)
Do **UMTJudge** bật cơ chế chống mất dữ liệu thi khi xóa nhầm stack, bạn cần xóa thủ công 2 tài nguyên lưu trữ nếu không còn nhu cầu giữ dữ liệu:
1. **Ổ đĩa EBS `gp3` 30 GB (`DeleteOnTermination: false`):**
 - Vào **EC2 Console → Elastic Block Store → Volumes**, tìm ổ 30 GB đang ở trạng thái `available` → chọn **Actions → Delete volume**.
2. **S3 Bucket sao lưu (`umtjudge-backups-049986643022-ap-southeast-1`, `DeletionPolicy: Retain`):**
 - Vào **Amazon S3 Console**, chọn bucket → nhấn **Empty** (xóa toàn bộ phiên bản Versioning) → sau đó nhấn **Delete**.

### Bước 3: Xác nhận không còn phát sinh phí
Kiểm tra mục **AWS Billing and Cost Management → Bills** sau 24 giờ (tại màn hình `Bills` như đã kiểm chứng ở mục 5.5) để đảm bảo không còn tài nguyên EC2, IPv4 hay EBS đang tính phí.

### Ảnh Đối Chiếu Khi Dọn Ổ EBS, S3 Bucket & Xác Nhận Hóa Đơn `$0`
![Ổ đĩa EBS gp3 cần xóa sau khi hoàn tất](/images/5-Workshop/17-ebs-gp3-encrypted.png)

![S3 Bucket sao lưu cần Empty trước khi Delete](/images/5-Workshop/04-s3-backups.png)

![Màn hình AWS Bills xác nhận không còn chi phí](/images/5-Workshop/12-aws-bills-breakdown.png)
