---
title: "Sharing and Feedback"
date: 2026-12-16
weight: 7
chapter: false
pre: " <b> 7. </b> "
---

### What I Learned Moving UMTJudge to AWS
Before joining First Cloud AI Journey, UMTJudge only ran locally in a single Windows/LAN environment. Moving it to AWS exposed real deployment issues that never appear on localhost: Windows backslash testcase paths breaking inside Linux containers, `g++` compilations hitting memory limits without swap on `t3.small`, raw SQLite file copies corrupting active WAL transactions, and CDN caching breaking live Socket.IO rooms. Working through those issues step by step made CloudFormation, IAM Roles, S3 backups, and CloudWatch much clearer than reading theory alone.

### Suggestions for the Program
- The requirement that live Production resources must match the submitted Draw.io architecture diagram was very practical because it forced me to check every arrow, security group port, and IAM action against reality.
- Adding a short troubleshooting note in the starter guide about Hugo Extended version updates (for example deprecated `.Site.Languages` / `getJSON` shortcodes in newer Hugo releases) would save new participants setup time when deploying `fcj-workshop-template`.

### Thanks
Thank you to the First Cloud AI Journey mentors, organizers, and AWS Study Group community for reviewing workshops and giving clear technical feedback throughout the internship.
