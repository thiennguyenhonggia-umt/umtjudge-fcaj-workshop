---
title: "Week 12: Architecture Diagram, Live Demo & Workshop Publishing"
date: 2026-12-12
weight: 12
chapter: false
pre: " <b> 1.12. </b> "
---

## Week 12 Objectives
- Align the Draw.io XML architecture diagram 100% with live Production (AWS4 official icons, zero fake service icons).
- Record a complete 4m22s split-screen Student|Teacher live AWS demo video and capture 10 AWS Console proofs.
- Build and validate the bilingual (`en`/`vi`) Hugo Workshop site and FCAJ submission package (`≤ 2 MB` `.md` + `.xml`).

## Daily Tasks & Hands-On Activities

| Day / Date | Task & Hands-On Activities | Deliverables / Verification |
|---|---|---|
| **Day 1**<br>12/12/2026 | Audit diagram vs rubric: remove non-AWS icons for Docker components, add `AWS Cloud` boundary, fix ECR push edge | Validated zero-overlap `UMTJudge_AWS_Architecture.xml` |
| **Day 2**<br>13/12/2026 | Record 4m22s split-screen live demo (`Demo_UMTJudge_AWS_Full_5p.mp4`) covering 14 scenarios & purge test data cleanly | 14 scenes verified, `12.15 MB`, production DB left clean |
| **Day 3**<br>14/12/2026 | Capture 10 crisp AWS Console screenshots across CloudFormation, EC2, CloudFront, S3, ECR, CW, SNS, SSM, IAM | All 10 console proofs archived & embedded |
| **Day 4**<br>15/12/2026 | Build bilingual Hugo site (`fcj-workshop-template`), integrate `Spec2IAM` AWS Study Group blog + Facebook link | Hugo Extended build `68 EN + 67 VI` pages (`0` errors) |
| **Day 5**<br>16/12/2026 | Audit against `/scoring/deductions`: eliminate duplicate `<h1>`s, enrich Worklog tables, prepare final FCAJ package | 100% rubric compliance & `0` broken assets verified |

## Key Week 12 Notes & Outcomes
- Removed stale template pages, added 10 real AWS Console screenshots, embedded the Spec2IAM Facebook proof, and patched `hugo-theme-learn` compatibility for Hugo `v0.172.3`.
- Recorded the 4m22s split-screen production demo (`Demo_UMTJudge_AWS_Full_5p.mp4`), cleaned temporary test users/contests from AWS DB, and audited all FCAJ rules.

## References
- AWS Architecture Icons - https://aws.amazon.com/architecture/icons/
- FCAJ Workshop & Deductions Rules - https://hcm-rules.awsfcaj.com/scoring/deductions
- Hugo Static Site Generator - https://gohugo.io/documentation/

## Execution Evidence

![Final UMTJudge AWS4 Architecture Diagram](/images/5-Workshop/architecture.png)

![Hall of Fame 3D and Score Distribution Analytics](/images/5-Workshop/demo-06-3d-stats-halloffame.png)
