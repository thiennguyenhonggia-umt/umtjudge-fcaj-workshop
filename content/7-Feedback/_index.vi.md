---
title: "Chia sẻ & Đóng góp ý kiến"
date: 2026-12-16
weight: 7
chapter: false
pre: " <b> 7. </b> "
---

### Trải nghiệm thực tế khi đưa UMTJudge lên AWS
Trước khi tham gia First Cloud AI Journey, dự án UMTJudge chủ yếu chỉ chạy nội bộ trong phòng máy LAN trên Windows. Khi đưa hẳn lên AWS EC2, nhiều lỗi thực tế mới lộ ra mà chạy localhost không bao giờ thấy: đường dẫn testcase dấu `\` khiến Linux báo `(Trống)`, biên dịch `g++` hết RAM nếu thiếu swap trên `t3.small`, copy thẳng file SQLite lúc đang ghi dễ gây `SQLITE_CORRUPT`, hay cấu hình cache sai trên CloudFront làm ngắt Socket.IO. Tự tay gỡ từng lỗi giúp mình hiểu rõ cách CloudFormation, IAM Role, S3 và CloudWatch phối hợp với nhau hơn hẳn việc chỉ đọc tài liệu lý thuyết.

### Góp ý nhỏ cho chương trình
- Quy định đối chiếu Production thực tế khớp 100% với sơ đồ Draw.io và bắt buộc tự kiểm chứng trên AWS Console rất hay, giúp tránh tình trạng vẽ cho đẹp nhưng không chạy được thật.
- Trong hướng dẫn dựng `fcj-workshop-template`, nếu bổ sung thêm một ghi chú nhỏ về các thay đổi cú pháp trên bản Hugo Extended mới (như `.Site.Languages` hay shortcode `getJSON` bị bỏ) sẽ giúp các bạn khóa sau đỡ mất thời gian sửa lỗi build ban đầu.

### Lời cảm ơn
Em xin cảm ơn các anh chị mentor, ban tổ chức chương trình First Cloud AI Journey và cộng đồng AWS Study Group đã hỗ trợ, góp ý và tạo môi trường thực hành thực tế rất bổ ích trong suốt thời gian qua.
