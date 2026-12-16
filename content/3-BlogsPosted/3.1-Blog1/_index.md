---
title: "Spec2IAM: Neuro-Symbolic IAM Compiler & Z3 SMT"
date: 2026-12-16
weight: 1
chapter: false
pre: " <b> 3.1. </b> "
---

- **Author:** Nguyễn Hồng Gia Thiên (`Thiên Nguyễn`) - Student ID (MSSV): `2605700265`
- **Published on:** [AWS Study Group - First Cloud AI Journey](https://web.facebook.com/groups/awsstudygroupfcj)
- **Direct Facebook Post Link:** [View Spec2IAM post on AWS Study Group](https://www.facebook.com/share/p/1Dy41dSrWA/)

## Published Post Proof on AWS Study Group

![Spec2IAM Facebook post on AWS Study Group](/images/3-BlogsPosted/spec2iam-fb-post.jpg)

## Problem Statement & Motivation

When deploying workloads on AWS, teams often have a well-structured `design.md` specification but struggle when translating requirements into **IAM Policy JSON** across thousands of AWS `Action`s and `ARN` patterns. Prompting an LLM to generate raw IAM Policy JSON directly introduces three major risks:

1. **Over-privileged resource wildcards:** Granting overly broad `"Resource": "*"` permissions.
2. **Missing transport and context security guardrails:** Omitting mandatory conditions such as enforcing HTTPS via `aws:SecureTransport`.
3. **Missing implicit runtime permissions:** Omitting required runtime operations (such as `dynamodb:UpdateItem`).

To address these issues, **Spec2IAM** was built as a **Neuro-Symbolic Compiler** (separating AI semantic extraction from formal mathematical verification) that compiles architectural specifications (`design.md`) into a **Least-Privilege AWS IAM Policy (`verified_iam_policy.json`)** backed by a machine-verifiable **Z3 SMT UNSAT** safety certificate.

## 1. Phase-Separated Compilation Pipeline

Rather than letting an LLM generate raw IAM JSON syntax directly, Spec2IAM restricts the LLM strictly to constrained semantic extraction, while all permission grounding and security verification run deterministically using domain ontologies and formal logic:

- **Phase 1: Frontend - Neural Semantic Extraction** (`compiler/neural_extractor.py`, `compiler/schema.py`)
 - Uses **Amazon Bedrock Converse API** (`apac.amazon.nova-pro-v1:0`, `T=0.0`) with forced tool calling (`emit_spec_intent_graph`) to extract architecture specs into a strongly typed AST (**`SpecIntentGraph`**) validated with **Pydantic v2**.
 - Each intent node captures `principal`, AWS `service`, access level (`Read`, `Write`, `List`, `Tagging`, `Permissions management`), target resource type (`bucket` vs `object`), and security constraints (`HttpsOnly`, `VpcOnly`, `PrincipalTagMatch`, `ViaServiceOnly`).
- **Phase 2: Middle-End - Deterministic Symbolic Grounding** (`compiler/symbolic_grounder.py`)
 - Grounds AST nodes against a local knowledge graph built from the **AWS Service Authorization Reference (SAR)** (`ontology/build_ontology.py`, `aws-sar-ontology.json`).
 - Filters actions strictly by access level and resource type, combined with **Token-Overlap Scoring** (`+5` exact-match bonus) to eliminate AI hallucinated IAM action names.
- **Phase 3: Backend - Z3 SMT Formal Verification**
 - Formally verifies permission boundaries and security constraints with the **Z3 SMT** solver, producing an **UNSAT** safety certificate alongside the final **Least-Privilege IAM Policy (`verified_iam_policy.json`)**.
