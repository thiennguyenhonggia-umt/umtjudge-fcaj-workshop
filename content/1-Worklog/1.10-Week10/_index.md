---
title: "Week 10: Live Anti-Cheat Forensics Verification (4 Objectives)"
date: 2026-12-04
weight: 10
chapter: false
pre: " <b> 1.10. </b> "
---

## Week 10 Objectives
- Validate all 4 core UMTJudge research objectives live over HTTPS and WSS on AWS EC2 + CloudFront.
- Verify real-time Socket.IO room updates on Proctor Live Monitor without exposing hidden testcases.
- Test C++17 grading verdicts (`AC`, `WA`, `CE`, `TLE`) directly inside the production Docker sandbox.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>04/12/2026 | Verify Objective 1: Server-side Heartbeat detects disconnect/Reboot/Live-USB & reconnect (`33ms` latency) | Live Monitor flags attention badge instantaneously |
| **Day 2**<br>05/12/2026 | Verify Objective 2: IP Subnet Guard blocks simulated external 4G/non-allowlist traffic (`403 IP_NOT_ALLOWED`) | Unauthorized access blocked at server (`104ms`) |
| **Day 3**<br>06/12/2026 | Verify Objective 3: Paste burst (`>150 chars / >15 lines`), Window Blur (`2/3` warning), & 3-gram Plagiarism diff | Red burst border + side-by-side code diff verified |
| **Day 4**<br>07/12/2026 | Verify Objective 4: `0s` Exam Lock (`29ms`), Submission Gate closure (`403`), and proctor unlock rescue banner; verify C++17 Sandbox (`g++ 12.2.0`): Custom Run (`9ms`), `AC` (`506ms`), `WA` (`498ms`), `CE` (`510ms`), `TLE` (`4986ms`) | Zero-second exam freeze verified live; all compiler/runtime verdicts & hidden test masking passed |

## Key Week 10 Notes & Outcomes
- Validated live Socket.IO WSS events for Objective 1 (`33ms` disconnect/reconnect) and Objective 3 (paste burst >150 chars & blur alerts on Proctor Live Monitor).
- Verified Objective 2 (`HTTP 403 IP_NOT_ALLOWED`) and Objective 4 (`29ms` 0-second exam lock + `HTTP 403` submission gate closure) directly against AWS.

## References
- Socket.IO Documentation - https://socket.io/docs/v4/
- GNU GCC C++ Standards - https://gcc.gnu.org/projects/cxx-status.html

## Execution Evidence

![Live Heartbeat Disconnect Detection on AWS](/images/5-Workshop/demo-07-heartbeat-reboot.png)

![Live Paste Burst Red Border Alert on AWS](/images/5-Workshop/demo-08-paste-burst-alert.png)
