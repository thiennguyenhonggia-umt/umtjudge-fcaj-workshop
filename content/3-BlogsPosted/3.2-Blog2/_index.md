---
title: "FallGuard AI PRO: 30-Service AWS Multi-AZ Architecture"
date: 2026-12-23
weight: 2
chapter: false
pre: " <b> 3.2. </b> "
---

| Metadata | Details |
|---|---|
| **Author** | Nguyễn Hồng Gia Thiên (Thiên Nguyễn) - Student ID: 2605700265 |
| **Published on** | [AWS Study Group - First Cloud AI Journey](https://web.facebook.com/groups/awsstudygroupfcj) |
| **Direct Post Link** | [View FallGuard AI PRO post on AWS Study Group](https://www.facebook.com/share/p/1KL7L8uWWJ/) ([Canonical Permalink](https://www.facebook.com/groups/awsstudygroupfcj/permalink/2380754382689520/)) |
| **AWS IaC Repository** | [FallGuard-AI-PRO-AWS on GitHub](https://github.com/thiennguyenhonggia-umt/FallGuard-AI-PRO-AWS) |
| **Live Demo** | [FallGuard AI PRO CloudFront Endpoint](https://df1dect2ftaaa.cloudfront.net) |

## Proof of Publication on AWS Study Group

![FallGuard AI PRO Facebook Post Proof - Header and Technical Overview](/images/3-BlogsPosted/fallguard-fb-post.png)

![FallGuard AI PRO Facebook Post Proof - Architecture Diagram and Community Q&A](/images/3-BlogsPosted/fallguard-fb-post-comments.png)

## Problem Statement

When migrating a real-time clinical AI application (fall detection from MoveNet/YOLO Pose edge video streams) onto AWS, single-server prototypes quickly run into four operational bottlenecks:

1. **WebSocket Fan-Out Storm vs. Cold Starts:** Pushing fall telemetry simultaneously to multiple nurse-station dashboards across AWS Lambda instances causes dropped connections or duplicate alerts if ingestion loops back into WebSocket broadcasts without idempotent state checks.
2. **Container Inference Latency vs. Compute Cost:** Keeping heavyweight GPU instances running 24/7 for low-traffic night shifts wastes budget, whereas CPU inference containers need deterministic memory sizing and dynamic scaling.
3. **Alert Fatigue & Escalation Reliability:** Fire-and-forget webhooks fail silently if an on-duty nurse does not acknowledge a critical fall within seconds, requiring a timed state machine that escalates unacknowledged incidents.
4. **Always-On Cloud Billing Creep:** Multi-AZ NAT Gateways, NATed ECS tasks, RDS, and ElastiCache nodes accumulate continuous hourly charges if dev/demo environments stay provisioned when idle.

## 4-Tier AWS Multi-AZ Architecture Overview

![FallGuard AI PRO 30-Service AWS Multi-AZ Architecture](/images/3-BlogsPosted/fallguard-aws-architecture.png)

| Architectural Tier | Core AWS Services | Key Design Responsibilities |
|---|---|---|
| **Edge, Zero-Trust Security & Auth** | Amazon CloudFront (HTTP/3), CloudFront Functions, AWS WAFv2, Amazon Cognito, AWS KMS CMK, AWS CloudTrail, Amazon GuardDuty, Secrets Manager & SSM | Serves static React SPA and local pose weights from S3 with COOP/COEP headers for WASM threads, enforces OWASP rate limits at the edge, authenticates users via Cognito JWT, and encrypts secrets/logs with customer-managed KMS keys. |
| **Hybrid Multi-AZ Compute & State** | Multi-AZ ALB, Amazon EC2 (`t3.medium`), Amazon ECR, ECS Fargate + Application Auto Scaling, RDS PostgreSQL 15, ElastiCache Redis | Weighted ALB routes traffic across EC2 Docker/Nginx and auto-scaling ECS Fargate ONNX containers (`1-4` tasks, `65%` CPU target) backed by RDS PostgreSQL 15 and Redis `30s` worker heartbeats. |
| **Serverless Event-Driven & Escalation** | API Gateway (HTTP & WebSocket), SQS + DLQ, 7x AWS Lambda, Amazon DynamoDB, AWS Step Functions, S3 MediaBucket, Amazon SES, Amazon SNS, Amazon Polly | Buffers `/ingest` telemetry through SQS FIFO/Standard queues, persists incidents in DynamoDB, broadcasts live alerts via WebSocket, runs a `60s` Step Functions ACK escalation check (`L2` alert if unacknowledged), and dispatches Vietnamese Amazon Polly neural audio plus HTML alerts via SES/SNS. |
| **GenAI Insights, AI FinOps & Observability** | Amazon Bedrock (Nova Micro), AWS Budgets, Cost Anomaly Detection, Amazon EventBridge, Amazon CloudWatch | Summarizes clinical handoff shift reports and anomaly spikes via Bedrock Nova Micro while enforcing daily ML spend anomaly detection, a `$25/month` budget threshold, and one-click Eco Mode sleep/wake scripts. |

## Key Production & CloudFormation Lessons Learned

1. **Never Echo WebSocket Broadcasts Back to `/ingest`:** Guard every incoming telemetry payload with an origin flag and client-side deduplication so WebSocket-synced alerts never re-enter the ingestion pipeline.
2. **Use `DependsOn` Explicitly for Edge Policies & Route Dependencies:** Separate CloudFront Origin Access Control, WAFv2 associations, and S3 bucket policies carefully to prevent CloudFormation race conditions during initial stack creation.
3. **Handle S3 Cache Invalidation Explicitly After Front-End Hotfixes:** Immutable hashed Vite bundles require an invalidation on `index.html` and exact `Cache-Control` alignment on CloudFront so browsers fetch patched WebSocket/biomechanics logic immediately.
4. **Decouple Heavy Inference with SQS + DLQ Before Database Writes:** Even when multiple cameras burst simultaneously, queueing telemetry prevents Lambda concurrency spikes from exhausting RDS connection pools.
5. **Pair Step Functions `Wait` States with DynamoDB Status Checks:** Waiting `60` seconds inside Step Functions is virtually zero-cost and avoids polling loops when escalating unacknowledged fall alerts.
6. **Build Eco Mode Controls Into Single-Stack Dev/Demo Deployments:** Providing an explicit sleep/wake toggle for NAT-free or scheduled ECS/EC2 capacity cuts recurring hourly costs by over `70%` outside active demo windows.
7. **Instrument FinOps Early via EventBridge + Bedrock:** Streaming Budget and Cost Anomaly alerts into a dedicated AI advisor lets operators correlate traffic bursts directly with estimated monthly run rates (~`$10–25/month` in idle/Eco Mode vs. ~`$120–160/month` full `24/7` Multi-AZ production).
