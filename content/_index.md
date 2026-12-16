---
title: "Internship Report"
date: 2026-10-26
weight: 1
chapter: false
---

# First Cloud AI Journey - Internship Report

<div class="fcaj-lead">
  <strong>UMTJudge</strong> is a cloud-native automated C++17 grading and real-time proctoring platform deployed on <strong>Amazon Web Services (ap-southeast-1, Singapore)</strong> with AWS CloudFormation, combining live server-side network forensics with automated edge delivery and encrypted S3 WAL backups.
</div>

<div class="fcaj-kpi-grid">
  <div class="fcaj-kpi-card accent-orange">
    <div class="fcaj-kpi-val">12 AWS Services</div>
    <div class="fcaj-kpi-lbl">14 CloudFormation resources in ap-southeast-1</div>
  </div>
  <div class="fcaj-kpi-card accent-green">
    <div class="fcaj-kpi-val">19/19 E2E PASS</div>
    <div class="fcaj-kpi-lbl">30 concurrent VN-SG requests, p50 = 198ms</div>
  </div>
  <div class="fcaj-kpi-card accent-blue">
    <div class="fcaj-kpi-val">~$25.91 / mo</div>
    <div class="fcaj-kpi-lbl">Drops to ~$8.75/mo with scheduled start/stop</div>
  </div>
  <div class="fcaj-kpi-card">
    <div class="fcaj-kpi-val">12 Weeks - 3 Events</div>
    <div class="fcaj-kpi-lbl">1 published blog, 4m22s live production demo</div>
  </div>
</div>

## Student & Internship Information

| Field | Details |
|---|---|
| **Full Name** | Nguyễn Hồng Gia Thiên |
| **Student ID (MSSV)** | 2605700265 |
| **Phone** | 0828687708 |
| **Email** | [thien.2605700265@st.umt.edu.vn](mailto:thien.2605700265@st.umt.edu.vn) |
| **University** | University of Management and Technology Ho Chi Minh City (UMT) |
| **Major** | Information Technology / Computer Science |
| **Program** | AWS First Cloud AI Journey (FCAJ) |
| **Internship Duration** | 26/10/2026 - 16/12/2026 |
| **Project Title** | UMTJudge - Cloud-Native Real-Time Exam Forensics & C++17 Sandbox Judge on AWS (ap-southeast-1) |

## Live Production, Source Code & Artifacts

| Resource | Link | Notes |
|---|---|---|
| **Primary HTTPS Domain** | https://umtjudge.13-229-194-139.sslip.io | Caddy Auto-SSL Let's Encrypt TLS 1.3 and WSS |
| **Global Edge CDN** | https://di62f176wx93d.cloudfront.net | Amazon CloudFront (HTTP/2, HTTP/3) and AWS Shield Standard |
| **Source Code (GitHub)** | https://github.com/thiennguyenhonggia-umt/umtjudge-aws | Full application code, Docker, CloudFormation IaC, and CI |
| **Live Production Demo Video** | [Watch Demo MP4 (4m22s)](/videos/Demo_UMTJudge_AWS_Full_5p.mp4) | Direct recording of all 4 anti-cheating objectives on AWS |
| **Architecture & IaC Files** | [UMTJudge_AWS_Architecture.xml](/attachments/UMTJudge_AWS_Architecture.xml) , [cloudformation-ec2.yaml](/attachments/cloudformation-ec2.yaml) | Editable Draw.io diagram source and AWS CloudFormation template |

## System Architecture Overview

![UMTJudge AWS Production Architecture](/images/5-Workshop/architecture.png)
<p class="fcaj-arch-caption">End-to-end production architecture of UMTJudge across 12 AWS services in ap-southeast-1 (Singapore).</p>

## Report Contents

| Section | Topic | Summary of Deliverables |
|---|---|---|
| **1** | [Worklog (Weeks 1 - 12)](1-Worklog/) | Weekly logs and daily execution tables from 26/10/2026 to 16/12/2026 |
| **2** | [Proposal - UMTJudge AWS Cloud Production](2-Proposal/) | Problem statement, architecture plan, timeline, ~$25.91/mo budget, and risk matrix |
| **3** | [Blogs Posted](3-BlogsPosted/) | Published **Spec2IAM** Neuro-Symbolic AWS IAM policy compiler article on AWS Study Group |
| **4** | [Events Participated](4-EventParticipated/) | Detailed recaps and 11 real attendance photos from 3 official AWS / FCAJ events |
| **5** | [Workshop - Deploying UMTJudge on AWS](5-Workshop/) | Step-by-step guide with 22 AWS Console proofs, 8 live system captures, 4m22s demo, 19/19 E2E results, cost optimization, and cleanup |
| **6** | [Self-Evaluation](6-Self-evaluation/) | Honest 8-criteria assessment covering technical depth, ownership, and communication |
| **7** | [Sharing and Feedback](7-Feedback/) | Reflections on the FCAJ mentorship experience and practical suggestions |
