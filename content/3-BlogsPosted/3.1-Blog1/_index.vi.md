---
title: "Spec2IAM: Neuro-Symbolic IAM Compiler & Z3 SMT"
date: 2026-12-15
weight: 1
chapter: false
pre: " <b> 3.1. </b> "
---

| Thông tin | Chi tiết |
|---|---|
| **Tác giả** | Nguyễn Hồng Gia Thiên (Thiên Nguyễn) - MSSV: 2605700265 |
| **Nơi đăng tải** | Nhóm cộng đồng [AWS Study Group - First Cloud AI Journey](https://web.facebook.com/groups/awsstudygroupfcj) |
| **Liên kết bài đăng** | [Xem bài đăng Spec2IAM trên AWS Study Group](https://www.facebook.com/share/p/1Dy41dSrWA/) |

## Minh chứng bài đăng trên AWS Study Group

![Bài đăng Spec2IAM trên AWS Study Group](/images/3-BlogsPosted/spec2iam-fb-post.jpg)

## Bài toán & Động lực thực hiện

Khi triển khai hệ thống trên AWS, nhiều người thường gặp cảnh tệp đặc tả design.md viết rất rõ ràng, nhưng tới bước viết **IAM Policy** lại lúng túng giữa hàng ngàn Action và cấu trúc ARN. Nếu dùng LLM sinh trực tiếp tệp JSON IAM Policy, đầu ra thường đối mặt với 3 rủi ro lớn:

1. Cấp dư quyền tài nguyên bằng "Resource": "\*" quá rộng so với nhu cầu sử dụng thật.
2. Bỏ sót các điều kiện bảo vệ ngữ cảnh và truyền tải bắt buộc như ép buộc HTTPS qua aws:SecureTransport.
3. Thiếu các thao tác ngầm định cần dùng lúc ứng dụng chạy (ví dụ dynamodb:UpdateItem).

Để giải quyết bài toán này, **Spec2IAM** được phát triển như một **Neuro-Symbolic Compiler** (trình biên dịch tách biệt pha giữa AI và Logic toán học), giúp biên dịch đặc tả kiến trúc (design.md) thành **Least-Privilege AWS IAM Policy (verified_iam_policy.json)** đi kèm chứng chỉ an toàn **Z3 SMT UNSAT** có thể kiểm chứng bằng máy.

## 1. Kiến trúc 3 pha tách biệt (Phase-Separated Compilation Pipeline)

Thay vì để LLM sinh thẳng cú pháp IAM JSON, Spec2IAM chỉ cho LLM làm nhiệm vụ trích xuất ngữ nghĩa có ràng buộc, còn toàn bộ quá trình ánh xạ quyền và kiểm chứng bảo mật chạy tất định bằng tri thức miền và logic hình thức.

Ở Phase 1 (Frontend - Neural Semantic Extraction, compiler/neural_extractor.py và compiler/schema.py), hệ thống gọi **Amazon Bedrock Converse API** (apac.amazon.nova-pro-v1:0, T=0.0) kèm ép buộc gọi hàm (emit_spec_intent_graph) để chuyển đặc tả thành cây cú pháp định kiểu mạnh **Typed AST (SpecIntentGraph)** kiểm tra qua **Pydantic v2**. Mỗi nút ý định ghi nhận rõ chủ thể (principal), dịch vụ AWS, cấp độ truy cập (Read, Write, List, Tagging, Permissions management), loại tài nguyên (bucket hay object) và ràng buộc bảo mật (HttpsOnly, VpcOnly, PrincipalTagMatch, ViaServiceOnly).

Sang Phase 2 (Middle-End - Deterministic Symbolic Grounding, compiler/symbolic_grounder.py), từng nút AST được đối chiếu với đồ thị tri thức cục bộ tạo từ **AWS Service Authorization Reference (SAR)** (ontology/build_ontology.py, aws-sar-ontology.json), lọc đúng theo cấp độ truy cập và loại tài nguyên kèm chấm điểm **Token-Overlap Scoring** (+5 điểm cho khớp chính xác) nhằm chặn việc AI tự bịa tên Action ngoài từ điển.

Cuối cùng ở Phase 3 (Backend - Z3 SMT Formal Verification), bộ giải **Z3 SMT** kiểm tra toán học các ràng buộc quyền và điều kiện bảo mật, xuất chứng chỉ an toàn **UNSAT** chứng minh không vi phạm chính sách cùng tệp **Least-Privilege IAM Policy (verified_iam_policy.json)**.
