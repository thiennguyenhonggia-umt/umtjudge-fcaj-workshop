---
title: "Week 5: Docker Multi-Stage Build & Amazon ECR Private Registry"
date: 2026-12-16
weight: 5
chapter: false
pre: " <b> 1.5. </b> "
---

## Week 5 Objectives
- Package frontend + backend + C++17 sandbox compiler cleanly using a multi-stage `Dockerfile`.
- Create private Amazon ECR repository `umtjudge-app` with `ScanOnPush: true` CVE scanning.
- Establish image version tagging (`1.9.0`, `latest`) and keep-5 lifecycle policy for instant rollback.

## Daily Tasks & Hands-On Activities

| Day | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1** | Fix `Dockerfile` Stage 1 (`vite.config.*` copy & `--ignore-scripts`) and Stage 2 native `better-sqlite3` build | Multi-stage build passes cleanly on Ubuntu 24.04 |
| **Day 2** | Configure `docker-compose.aws.yml` with `umtjudge_app` (:4000) and lightweight `caddy:2-alpine` (~12 MB) | Compose stack passes HTTP `/api/ping` healthcheck |
| **Day 3** | Create Amazon ECR repo `umtjudge-app` with `ScanOnPush: true` and `Keep last 5 images` lifecycle policy | Private registry provisioned with bounded cost (~$0.10/mo) |
| **Day 4** | Authenticate Docker using IAM Role (`aws ecr get-login-password`) and push `1.9.0` & `latest` | Images pushed & scanned cleanly in ECR Console |
| **Day 5** | Document container rollback procedure using previous ECR version digests | Tested instant version switch runbook |

## Key Week 5 Notes & Outcomes
- Fixed `Dockerfile` Stage 1 build failures by changing `vite.config.ts` to `vite.config.*` (`vite.config.mjs`) and skipping native rebuilds in Stage 1 via `--ignore-scripts`.
- Kept Stage 2 native `better-sqlite3` build intact and pushed tagged image `1.9.0` to private Amazon ECR with `ScanOnPush: true`.

## References
- Amazon ECR Image Scanning - https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning.html
- Amazon ECR Lifecycle Policies - https://docs.aws.amazon.com/AmazonECR/latest/userguide/LifecyclePolicies.html
