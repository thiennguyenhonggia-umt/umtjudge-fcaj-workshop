---
title: "Tuần 6: Hạ Tầng Bằng Mã Với AWS CloudFormation (IaC)"
date: 2026-11-17
weight: 6
chapter: false
pre: " <b> 1.6. </b> "
---

## Mục tiêu Tuần 6
- Khai báo toàn bộ 14 tài nguyên thuộc 12 dịch vụ AWS trong `deploy/aws/cloudformation-ec2.yaml`.
- Loại bỏ AMI cứng bằng tham số SSM Public Parameter tự lấy Ubuntu 24.04 LTS mới nhất mọi Region.
- Khắc phục các lỗi cú pháp thực tế và đưa stack `umtjudge-prod` đạt `UPDATE_COMPLETE`.

## Bảng Công Việc Chi Tiết Theo Ngày

| Ngày / Thời gian | Nội dung công việc & Thực hành | Kết quả / Kiểm chứng |
|---|---|---|
| **Ngày 1**<br>17/11/2026 | Thiết kế template CloudFormation tham số hóa (`KeyName`, `InstanceType`, `VolumeSizeGB`, `SSHAllowedCidr`) | Tái sử dụng linh hoạt ở mọi AWS Region |
| **Ngày 2**<br>18/11/2026 | Tích hợp tham số SSM AMI tự động và IAM Role + Instance Profile quyền tối thiểu | Triển khai sạch không phụ thuộc AMI thủ công |
| **Ngày 3**<br>19/11/2026 | Xử lý lỗi ký tự nháy đơn ở mô tả SecurityGroup (`Let's Encrypt` → `Lets Encrypt`) | Template vượt qua kiểm tra cú pháp CloudFormation |
| **Ngày 4**<br>20/11/2026 | Chạy stack `umtjudge-prod`, kiểm chứng toàn bộ Outputs và 14 tài nguyên được tạo; hoàn thiện script 1-click `deploy-to-ec2.ps1` (sửa pipe bash stdin & `--env-file`) | 100% tài nguyên vận hành đồng bộ; triển khai code và dữ liệu chỉ với 1 câu lệnh |

## Ghi Chú Kỹ Thuật & Kết Quả Tuần 6
- Xử lý lỗi kiểm tra cú pháp CloudFormation ở SecurityGroup do ký tự nháy đơn trong `Let's Encrypt` (đổi sang `Lets Encrypt`).
- Sửa `deploy-to-ec2.ps1` truyền đúng `--env-file` cho Docker Compose và pipe lệnh bash qua stdin để tránh lỗi xuống dòng CRLF từ Windows.

## Tài liệu tham khảo
- AWS CloudFormation User Guide - https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/Welcome.html
- Dynamic Ubuntu AMI Parameters - https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-public-parameters-ami.html

## Minh chứng thực hiện

![Stack CloudFormation umtjudge-prod 14 tài nguyên](/images/5-Workshop/01-cloudformation-stack.png)

![Thông số Outputs của Stack CloudFormation](/images/5-Workshop/15-cloudformation-outputs.png)
