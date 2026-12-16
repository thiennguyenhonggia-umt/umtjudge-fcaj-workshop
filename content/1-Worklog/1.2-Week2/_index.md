---
title: "Week 2: Amazon VPC, Security Groups & Elastic IP"
date: 2026-10-31
weight: 2
chapter: false
pre: " <b> 1.2. </b> "
---

## Week 2 Objectives
- Design network perimeter and stateful firewall rules for HTTP, HTTPS, WebSocket, and SSH administration.
- Provision a static IPv4 Elastic IP (`13.229.194.139`) so DNS and exam clients stay stable across restarts.
- Separate SSH administration permissions and prepare `.pem` key-pair hygiene.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>31/10/2026 | Create `umtjudge-key` RSA `.pem` key pair in `ap-southeast-1` and set strict local ACL permissions | Key pair ready for OpenSSH automation |
| **Day 2**<br>01/11/2026 | Design VPC Security Group `umtjudge-prod-sg` ingress rules for TCP `22, 80, 443, 4000` | SG rule matrix documented with least-port exposure |
| **Day 3**<br>02/11/2026 | Allocate VPC Elastic IP (`13.229.194.139`) and map DNS failover behavior | Static IPv4 reserved for origin & wildcard DNS |
| **Day 4**<br>03/11/2026 | Analyze Origin security trade-offs (`SSHAllowedCidr` `/32`, SSM Session Manager & CloudFront Prefix List); verify SSH connectivity, latency baseline, and TCP port reachability across `ap-southeast-1a` | Production hardening checklist drafted; baseline network tests passed cleanly |

## Key Week 2 Notes & Outcomes
- Restricted `.pem` file NTFS permissions (`icacls`) so Windows OpenSSH accepted `umtjudge-key.pem` without permission warnings.
- Separated admin access (TCP 22) from web/WSS ports (80, 443, 4000) in `umtjudge-prod-sg` and documented future SSM Session Manager replacement.

## References
- Amazon VPC Security Groups - https://docs.aws.amazon.com/vpc/latest/userguide/vpc-security-groups.html
- Elastic IP Addresses - https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/elastic-ip-addresses-eip.html
- AWS Managed Prefix Lists - https://docs.aws.amazon.com/vpc/latest/userguide/managed-prefix-lists.html

## Execution Evidence

![VPC Security Group umtjudge-prod-sg Inbound Rules](/images/5-Workshop/16-vpc-security-group.png)
