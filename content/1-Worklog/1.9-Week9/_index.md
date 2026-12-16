---
title: "Week 9: Database Migration & Cross-Platform Testcase Parity"
date: 2026-11-30
weight: 9
chapter: false
pre: " <b> 1.9. </b> "
---

## Week 9 Objectives
- Diagnose and fix Windows vs Linux path separator bugs blocking testcase loading on Linux Docker.
- Prevent SQLite `SQLITE_CORRUPT` during transfers by checkpointing WAL and cleaning stale `-wal`/`-shm` files.
- Achieve 100% dataset parity across Local Windows, EC2 EBS `gp3`, and Amazon S3 backups.

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>30/11/2026 | Debug `(Trống)` testcase modal on AWS; identify Windows `\` path strings in `test_cases.input_path` | Root cause localized in `problems.cjs` |
| **Day 2**<br>01/12/2026 | Patch `resolveTestcasePath` & `setProblemTestCases` in `server/database/repos/problems.cjs` to normalize `\` → `/` | Cross-platform path handling fixed cleanly |
| **Day 3**<br>02/12/2026 | Fix `PS6_ON_2` generator `EPIPE` issue via file descriptor stdin and hydrate 19 Topic-6 + 106 Roadmap problems | 225/248 problems hydrated with 1,475 testcases |
| **Day 4**<br>03/12/2026 | Implement clean SQLite `PRAGMA wal_checkpoint(TRUNCATE)` & `-wal/-shm` cleanup in `deploy-to-ec2.ps1`; sync all `2,969` `.inp/.out` files to EC2 EBS and S3; verify `35u / 248p / 21c / 189s` parity | Zero DB corruption across transfers verified; 100% parity confirmed (`2,972` S3 objects, `~197.4 MB`) |

## Key Week 9 Notes & Outcomes
- Root-caused empty testcases on Linux (`(Trống)`) to Windows `\` separators in `schooljudge.db` and normalized `\` -> `/` in `server/database/repos/problems.cjs`.
- Used file descriptor `fs.openSync` stdin for `PS6_ON_2` output generation to eliminate `EPIPE` errors and truncated/cleaned `-wal`/`-shm` files on transfer.

## References
- SQLite Write-Ahead Logging - https://www.sqlite.org/wal.html
- better-sqlite3 Online Backup API - https://github.com/WiseLibs/better-sqlite3/blob/master/docs/api.md#backupdestination-options---promise

## Execution Evidence

![Verified Real INP and OUT Testcase on AWS](/images/5-Workshop/demo-02-testcase-inp-out.png)
