---
title: "Event 1"
date: 2026-10-31
weight: 1
chapter: false
pre: " <b> 4.1. </b> "
---

## AWS First Cloud AI Journey Community Day 2026 (FCAJ Community Day)

| Item | Details |
|---|---|
| **Date & Time** | Saturday, October 31, 2026 (09:00 AM - 12:00 PM) |
| **Location** | AWS Vietnam Office, 26th Floor, Bitexco Financial Tower, 2 Hai Trieu Street, District 1, Ho Chi Minh City |
| **Organizer** | AWS First Cloud AI Journey (FCAJ / AWS Study Group VN) |
| **Attendee** | Nguyễn Hồng Gia Thiên - MSSV: 2605700265 |

### Verified Agenda & Speakers

Six speakers from industry partners and FCAJ shared talks on the morning program: **Thinh Nguyen** (STYL Solutions), **Henry Duc Bui** (CloudThinker), **Hung Tran** (NAB), **Dao Luong** (FCAJ), **Khang Duong** (FCAJ), and **Tuan Tran** (FCAJ).

1. 09:00 - 09:25: **Lessons Learned from Building Software Factories** (real-world pitfalls and practices when building software delivery workflows at scale).
2. 09:30 - 09:55: **Education** (bridging university coursework and enterprise cloud engineering expectations).
3. 10:00 - 10:25: **AWS Lambda Web Functions: Rethinking Serverless Web Architecture** (native HTTP handling, 128-request concurrency, Active CPU Billing, and live benchmarks against Docker on EC2/ECS).
4. 10:30 - 11:00: **Amazon SQS: Building Asynchronous Systems** (using queues to decouple services and handle burst workloads).
5. 11:00 - 11:25: **My 3-Month AWS Internship Journey** (applying AWS services to a real student project and lessons learned for interns).
6. 11:30 - 12:00: **Start & Maintain Consistency with Open Source Contributing** (first contributions, habits, and steady skill growth).

### Notes from the Session
The two sessions I paid closest attention to were **AWS Lambda Web Functions** vs Docker on EC2/ECS, and **Amazon SQS**. Comparing native HTTP serverless functions against EC2 containers gave me a clear reference point for **UMTJudge**: because our C++17 sandbox needs persistent WebSocket (Socket.IO) rooms and long-running g++ subprocess compilation, keeping the core judge in Docker on EC2 makes more sense right now, while moving heavier grading workers behind an **Amazon SQS** queue is the logical step when scaling above single-host capacity. I also picked up useful practical perspective from the **3-Month AWS Internship Journey** session on scoping an MVP before presentation week.

### Check-in & Event Proof Photos

#### 1. Personal Check-in at AWS Vietnam Office (Bitexco Financial Tower)
![Personal check-in at AWS Vietnam Office during FCAJ Community Day](/images/4-EventParticipated/event1-checkin.jpg)

#### 2. Technical Session in the Main Hall
![Technical session in the auditorium at FCAJ Community Day](/images/4-EventParticipated/event1-session.jpg)

#### 3. Official Event Registration QR Pass
![Official FCAJ Community Day QR pass for NGUYEN HONG GIA THIEN on Oct 31, 2026](/images/4-EventParticipated/event1-ticket.jpg)
