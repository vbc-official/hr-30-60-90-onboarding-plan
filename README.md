# Thiết kế lộ trình hội nhập nhân sự mới 30-60-90 ngày

> **Nhóm chuyên môn:** Nhân sự, Lao động, Lương & BHXH 2026 | **Kho độc lập:** `vbc-official/hr-30-60-90-onboarding-plan` | **Giấy phép:** MIT

Xây dựng kế hoạch hội nhập toàn diện 30-60-90 ngày (Onboarding Plan) giúp nhân sự mới nắm bắt văn hóa, quy trình, công cụ và đạt được kết quả công việc sớm nhất, giảm tỷ lệ nghỉ việc trong thời gian thử việc.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thiết kế lộ trình hội nhập nhân sự mới 30-60-90 ngày** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi chuẩn bị tiếp nhận nhân sự mới (đặc biệt là cấp chuyên viên, quản lý hoặc vị trí làm việc từ xa).
- Khi doanh nghiệp có tỷ lệ nghỉ việc trong 2-3 tháng đầu cao và cần chuẩn hóa trải nghiệm nhân viên mới.
- Khi cần gắn kết lộ trình hội nhập với tiêu chí đánh giá thử việc 60 ngày.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `hr-30-60-90-onboarding-plan` để thực hiện: Thiết kế lộ trình hội nhập nhân sự mới 30-60-90 ngày."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thiết kế lộ trình hội nhập nhân sự mới 30-60-90 ngày."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thiết kế lộ trình hội nhập nhân sự mới 30-60-90 ngày."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Thực tiễn quản trị trải nghiệm nhân viên (Employee Experience & Onboarding Best Practices - Khung 4C).
- Bộ luật Lao động 2019 (Điều 25, Điều 27 về mốc đánh giá thử việc 30 ngày / 60 ngày / 180 ngày).
- Luật An toàn, vệ sinh lao động 2015 (nghĩa vụ huấn luyện an toàn, phổ biến nội quy cho nhân sự mới nhận việc).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin vị trí và cấp bậc** | Chức danh, phòng ban, người quản lý trực tiếp và người hướng dẫn đồng hành (Buddy). |
| **Mục tiêu kỳ vọng trong thời gian thử việc** | Các đầu việc cần nắm vững và kết quả cần bàn giao ở mốc 30, 60 và 90 ngày. |
| **Tài liệu và hệ thống nội bộ** | Sổ tay nhân viên, Nội quy lao động, tài khoản email, ERP/CRM, quy trình làm việc cần đào tạo. |
| **Các bên liên quan cần kết nối** | Danh sách các phòng ban/cá nhân nhân sự mới cần gặp gỡ làm quen trong tuần đầu. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin vị trí và cấp bậc": "<Chức danh, phòng ban, người quản lý trực tiếp và>",
  "Mục tiêu kỳ vọng trong thời gian thử việc": "<Các đầu việc cần nắm vững và kết quả cần bàn gia>",
  "Tài liệu và hệ thống nội bộ": "<Sổ tay nhân viên, Nội quy lao động, tài khoản em>",
  "Các bên liên quan cần kết nối": "<Danh sách các phòng ban/cá nhân nhân sự mới cần >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Giai đoạn Tiền hội nhập (Pre-boarding: Trước ngày nhận việc)
  - Gửi email chào mừng kèm lịch trình tuần đầu tiên, hướng dẫn trang phục, gửi xe và hồ sơ cần mang theo.
  - Chuẩn bị sẵn bàn làm việc, máy tính, tài khoản hệ thống, thẻ ra vào và phân công Buddy trước ngày nhân sự đến.

### Bước 2: Giai đoạn 30 ngày đầu tiên - Học hỏi & Hòa nhập (Learn & Integrate)
  - Hoàn tất đào tạo Nội quy lao động, văn hóa công ty, chính sách HR, an toàn bảo mật thông tin và các công cụ làm việc.
  - Thực hiện các buổi 1-on-1 với quản lý, Buddy và gặp gỡ các phòng ban liên quan; hoàn thành các nhiệm vụ làm quen quy mô nhỏ (Quick Wins).

### Bước 3: Giai đoạn Ngày 31-60 - Đóng góp & Thực thi (Contribute & Execute)
  - Nhân sự mới trực tiếp đảm nhận các đầu việc cốt lõi theo JD dưới sự giám sát định kỳ của quản lý.
  - Tổ chức buổi đánh giá giữa kỳ (Check-in ngày 45) và đánh giá kết thúc thử việc chính thức (trước ngày 60 đối với vị trí thử việc 60 ngày).

### Bước 4: Giai đoạn Ngày 61-90 - Tự chủ & Tối ưu (Own & Optimize)
  - Nhân sự vận hành độc lập công việc, chịu trách nhiệm hoàn toàn với KPI được giao và đề xuất cải tiến quy trình.
  - Thực hiện khảo sát mức độ hài lòng về quá trình Onboarding (90-day Pulse Survey) và chốt mục tiêu cho chu kỳ đánh giá tiếp theo.

### Bước 5: Thiết lập cơ chế Check-in và đo lường hiệu quả
  - Đặt lịch cố định các buổi họp 1-on-1 vào cuối tuần 1, ngày 30, ngày 45, ngày 60 và ngày 90.
  - Ghi nhận phản hồi hai chiều để kịp thời hỗ trợ hoặc điều chỉnh mục tiêu nếu có vướng mắc.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc 4C của Onboarding: Compliance (Tuân thủ nội quy/giấy tờ) -> Clarification (Làm rõ kỳ vọng công việc) -> Culture (Văn hóa) -> Connection (Kết nối đồng nghiệp).
- Đồng bộ pháp lý: Nếu thời gian thử việc là 60 ngày, phải hoàn tất đánh giá đạt/không đạt trước ngày thứ 60; mốc 90 ngày là giai đoạn tăng tốc sau khi đã ký HĐLĐ chính thức.
- Tỷ lệ phân bổ thời gian mục tiêu 30-60-90: 30 ngày đầu (70% học hỏi, 30% thực hành); 30 ngày giữa (30% học hỏi, 70% thực thi); 30 ngày cuối (100% làm chủ công việc và tối ưu).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Ngày đầu đi làm nhân sự mới chưa có máy tính, chưa có tài khoản hoặc không ai biết để tiếp đón.
- [!] Chỉ giao tài liệu tự đọc mà không có lịch trao đổi cụ thể với quản lý hoặc Buddy.
- [!] Đợi đến ngày cuối cùng của hạn thử việc mới đánh giá, khiến nhân sự bất ngờ nếu không đạt yêu cầu.

### Checklist đầu ra bắt buộc
- [ ] Checklist chuẩn bị tiền hội nhập (Pre-boarding) cho HR - IT - Admin - Quản lý.
- [ ] Bảng lộ trình mục tiêu 30-60-90 ngày chi tiết theo tuần/giai đoạn gắn với KPI cụ thể.
- [ ] Lịch trình tuần đầu tiên (First Week Schedule) và hướng dẫn vai trò Buddy.
- [ ] Mẫu câu hỏi Check-in 1-on-1 mốc 30-60-90 ngày và Phiếu khảo sát trải nghiệm Onboarding.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/hr-30-60-90-onboarding-plan.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\hr-30-60-90-onboarding-plan` (Windows) hoặc `~/.gemini/config/plugins/hr-30-60-90-onboarding-plan` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/hr-30-60-90-onboarding-plan/` vào `.agents/skills/hr-30-60-90-onboarding-plan` hoặc `.claude/skills/hr-30-60-90-onboarding-plan`.

### Cấu trúc tệp trong Repository
```text
hr-30-60-90-onboarding-plan/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/hr-30-60-90-onboarding-plan/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
