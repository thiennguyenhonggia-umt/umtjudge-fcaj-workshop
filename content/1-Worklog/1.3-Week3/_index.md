---
title: "Week 3: Amazon EC2, Encrypted EBS gp3 & Linux Administration"
date: 2026-11-04
weight: 3
chapter: false
pre: " <b> 1.3. </b> "
---

## Week 3 Objectives
- Right-size EC2 (t3.small: 2 vCPU burstable, 2 GB RAM + 2 GB Swap) for concurrent Node.js + GNU g++ 12.2.0 builds.
- Configure AES-256 encrypted 30 GB EBS gp3 storage (3,000 IOPS / 125 MB/s, DeleteOnTermination: false).
- Validate Ubuntu 24.04 LTS bootstrap and IMDSv2 metadata token security.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>04/11/2026 | Benchmark t3.micro vs t3.small during parallel g++ & npm builds; decide on t3.small + 2 GB swap | Zero OOM crashes under compilation burst |
| **Day 2**<br>05/11/2026 | Compare EBS gp2 (90 IOPS at 30 GB) vs gp3 (3,000 IOPS baseline at ~20% lower unit price) | Selected 30 GB gp3 (Encrypted: true) |
| **Day 3**<br>06/11/2026 | Configure /opt/umtjudge directory layout and verify EBS DeleteOnTermination: false retention safety | Data volume persists across instance termination |
| **Day 4**<br>07/11/2026 | Install Docker CE, Buildx & Compose plugin cleanly via UserData on Ubuntu 24.04 LTS; verify IMDSv2 token retrieval (169.254.169.254/latest/api/token), AZ ap-southeast-1a, and disk/RAM utilization | Docker daemon enabled and ubuntu group configured; live telemetry verified (884Mi/1.9Gi RAM, 31% disk) |

## Key Week 3 Notes & Outcomes
Adding a 2 GB /swapfile on Ubuntu 24.04 LTS stopped memory spikes from crashing npm ci and parallel g++ 12.2.0 builds on the 2 GB t3.small host. At the storage layer, turning on Encrypted: true and DeleteOnTermination: false on the 30 GB gp3 volume keeps database and testcase files safe while holding 3,000 baseline IOPS.

## References
- Amazon EC2 t3 Instances - https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/burstable-performance-instances.html
- Amazon EBS gp3 Volumes - https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volume-types.html
- Use IMDSv2 - https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-service.html

## Execution Evidence

![EC2 Instance umtjudge-prod-ec2 Running](/images/5-Workshop/02-ec2-instance.png)

![Encrypted 30 GiB EBS gp3 Volume](/images/5-Workshop/17-ebs-gp3-encrypted.png)
