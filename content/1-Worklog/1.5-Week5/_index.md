---
title: "Week 5: Docker Multi-Stage Build & Amazon ECR Private Registry"
date: 2026-11-13
weight: 5
chapter: false
pre: " <b> 1.5. </b> "
---

## Week 5 Objectives
- Package frontend + backend + C++17 sandbox compiler cleanly using a multi-stage Dockerfile.
- Create private Amazon ECR repository umtjudge-app with ScanOnPush: true CVE scanning.
- Establish image version tagging (1.9.0, latest) and keep-5 lifecycle policy for instant rollback.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>13/11/2026 | Fix Dockerfile Stage 1 (vite.config.\* copy & --ignore-scripts) and Stage 2 native better-sqlite3 build | Multi-stage build passes cleanly on Ubuntu 24.04 |
| **Day 2**<br>14/11/2026 | Configure docker-compose.aws.yml with umtjudge_app (:4000) and lightweight caddy:2-alpine (~12 MB) | Compose stack passes HTTP /api/ping healthcheck |
| **Day 3**<br>15/11/2026 | Create Amazon ECR repo umtjudge-app with ScanOnPush: true and Keep last 5 images lifecycle policy | Private registry provisioned with bounded cost (~$0.10/mo) |
| **Day 4**<br>16/11/2026 | Authenticate Docker using IAM Role (aws ecr get-login-password) and push 1.9.0 & latest; document container rollback procedure using previous ECR version digests | Images pushed & scanned cleanly in ECR Console; tested instant version switch runbook |

## Key Week 5 Notes & Outcomes
The first Docker build broke in Stage 1 because Vite uses vite.config.mjs instead of .ts and native modules tried compiling too early, so changing the copy pattern to vite.config.\* and adding --ignore-scripts resolved it. Stage 2 kept the full g++ and python3 toolchain so better-sqlite3 compiled natively before pushing image tag 1.9.0 to Amazon ECR with ScanOnPush enabled.

## References
- Amazon ECR Image Scanning - https://docs.aws.amazon.com/AmazonECR/latest/userguide/image-scanning.html
- Amazon ECR Lifecycle Policies - https://docs.aws.amazon.com/AmazonECR/latest/userguide/LifecyclePolicies.html

## Execution Evidence

![Amazon ECR Repository umtjudge-app](/images/5-Workshop/05-ecr-repository.png)
