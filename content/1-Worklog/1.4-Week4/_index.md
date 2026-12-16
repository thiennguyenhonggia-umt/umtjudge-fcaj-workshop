---
title: "Week 4: Amazon S3 Encrypted Backups, Versioning & Lifecycle"
date: 2026-11-08
weight: 4
chapter: false
pre: " <b> 1.4. </b> "
---

## Week 4 Objectives
- Create an off-host durable backup tier on Amazon S3 (`99.999999999%` durability across AZs).
- Enforce security controls: SSE-S3 AES-256 default encryption, Versioning, and 4/4 Block Public Access.
- Automate cost control via 30-day object expiration and 14-day noncurrent version cleanup.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>08/11/2026 | Define S3 bucket naming & retention policies (`umtjudge-backups-049986643022-ap-southeast-1`, `Retain`) | Bucket protected against stack deletion |
| **Day 2**<br>09/11/2026 | Enable Server-Side Encryption (`AES256`) and all 4 `PublicAccessBlockConfiguration` flags | Zero public bucket/object exposure verified |
| **Day 3**<br>10/11/2026 | Configure Versioning + Lifecycle rules (`ExpirationInDays: 30`, `NoncurrentDays: 14`) | Bounded S3 storage growth (<$0.01/mo) |
| **Day 4**<br>11/11/2026 | Build IAM inline policy scoping S3 access exclusively to the exact backup bucket ARN | Least-privilege S3 write/sync permissions applied |
| **Day 5**<br>12/11/2026 | Test manual S3 sync (`storage/testcases/` + `uploads/`) and verify encrypted object metadata | 2,969 testcase files backed up cleanly with AES-256 |

## Key Week 4 Notes & Outcomes
- Verified all four S3 Block Public Access settings (`BlockPublicAcls`, `IgnorePublicAcls`, `BlockPublicPolicy`, `RestrictPublicBuckets`) stayed enabled.
- Set 30-day object expiration and 14-day noncurrent version cleanup so daily database backups never grow unchecked.

## References
- Amazon S3 Encryption - https://docs.aws.amazon.com/AmazonS3/latest/userguide/default-bucket-encryption.html
- Amazon S3 Lifecycle - https://docs.aws.amazon.com/AmazonS3/latest/userguide/object-lifecycle-mgmt.html
- Block Public Access - https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html

## Execution Evidence

![Amazon S3 Bucket Versioning Enabled](/images/5-Workshop/18a-s3-versioning.png)

![Amazon S3 SSE-S3 Encryption](/images/5-Workshop/18b-s3-default-encryption.png)

![Amazon S3 Block Public Access 4/4 On](/images/5-Workshop/19-s3-block-public-access.png)
