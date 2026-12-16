---
title: "Week 7: Amazon CloudFront, AWS Shield Std & Caddy Auto-SSL"
date: 2026-11-21
weight: 7
chapter: false
pre: " <b> 1.7. </b> "
---

## Week 7 Objectives
- Configure global HTTPS CDN edge delivery (HTTP/2 & HTTP/3) fronted by AWS Shield Standard.
- Ensure dynamic API responses, JWT/Bearer headers, and Socket.IO WebSockets pass uncached via CachingDisabled + AllViewer.
- Enable automated Let's Encrypt TLS 1.3 certificates on umtjudge.13-229-194-139.sslip.io via Caddy.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>21/11/2026 | Provision CloudFront E25KKW7LMYN62D (PriceClass_200, http2and3, redirect-to-https, Compress: true) | Global edge endpoint di62f176wx93d.cloudfront.net live |
| **Day 2**<br>22/11/2026 | Bind AWS Managed Policies CachingDisabled + AllViewer to preserve Authorization headers & WSS upgrades | Verified dynamic login & real-time room sync over CDN |
| **Day 3**<br>23/11/2026 | Configure Caddy automatic HTTPS (umtjudge.13-229-194-139.sslip.io) proxying port 443 -> app:4000 | Valid Let's Encrypt TLS 1.3 cert issued in seconds |
| **Day 4**<br>24/11/2026 | Verify AWS Shield Standard L3/L4 protection active at CloudFront edge & test HTTPS latency (51ms / 182ms); document CloudFront Origin HTTPS hardening plan (ACM + Custom Domain + Managed Prefix List closing port 4000) | both HTTPS endpoints pass curl -I TLS checks; next security improvements noted |

## Key Week 7 Notes & Outcomes
Binding CloudFront's CachingDisabled and AllViewer managed policies solved two edge issues at once: Bearer Authorization headers passed through cleanly, and Socket.IO WebSocket upgrades stopped dropping. On the direct origin host, caddy:2-alpine handles automatic Let's Encrypt TLS 1.3 certificates for umtjudge.13-229-194-139.sslip.io alongside CloudFront HTTP/3.

## References
- Amazon CloudFront Cache Policies - https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/using-managed-cache-policies.html
- AWS Shield Standard - https://docs.aws.amazon.com/waf/latest/developerguide/ddos-overview.html
- Caddy Automatic HTTPS - https://caddyserver.com/docs/automatic-https

## Execution Evidence

![Amazon CloudFront Distribution E25KKW7LMYN62D](/images/5-Workshop/03-cloudfront-cdn.png)

![Amazon CloudFront Cache and Origin Behaviors](/images/5-Workshop/21-cloudfront-behaviors.png)
