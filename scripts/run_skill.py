#!/usr/bin/env python3
"""Python runner and input validator for hr-30-60-90-onboarding-plan."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "070",
  "slug": "hr-30-60-90-onboarding-plan",
  "title": "Thiết kế lộ trình hội nhập nhân sự mới 30-60-90 ngày",
  "description": "Xây dựng kế hoạch hội nhập toàn diện 30-60-90 ngày (Onboarding Plan) giúp nhân sự mới nắm bắt văn hóa, quy trình, công cụ và đạt được kết quả công việc sớm nhất, giảm tỷ lệ nghỉ việc trong thời gian thử việc.",
  "category": "Nhân sự, Lao động, Lương & BHXH 2026",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin vị trí và cấp bậc",
      "detail": "Chức danh, phòng ban, người quản lý trực tiếp và người hướng dẫn đồng hành (Buddy)."
    },
    {
      "field": "Mục tiêu kỳ vọng trong thời gian thử việc",
      "detail": "Các đầu việc cần nắm vững và kết quả cần bàn giao ở mốc 30, 60 và 90 ngày."
    },
    {
      "field": "Tài liệu và hệ thống nội bộ",
      "detail": "Sổ tay nhân viên, Nội quy lao động, tài khoản email, ERP/CRM, quy trình làm việc cần đào tạo."
    },
    {
      "field": "Các bên liên quan cần kết nối",
      "detail": "Danh sách các phòng ban/cá nhân nhân sự mới cần gặp gỡ làm quen trong tuần đầu."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Giai đoạn Tiền hội nhập (Pre-boarding: Trước ngày nhận việc)",
      "actions": [
        "Gửi email chào mừng kèm lịch trình tuần đầu tiên, hướng dẫn trang phục, gửi xe và hồ sơ cần mang theo.",
        "Chuẩn bị sẵn bàn làm việc, máy tính, tài khoản hệ thống, thẻ ra vào và phân công Buddy trước ngày nhân sự đến."
      ]
    },
    {
      "stepTitle": "Giai đoạn 30 ngày đầu tiên - Học hỏi & Hòa nhập (Learn & Integrate)",
      "actions": [
        "Hoàn tất đào tạo Nội quy lao động, văn hóa công ty, chính sách HR, an toàn bảo mật thông tin và các công cụ làm việc.",
        "Thực hiện các buổi 1-on-1 với quản lý, Buddy và gặp gỡ các phòng ban liên quan; hoàn thành các nhiệm vụ làm quen quy mô nhỏ (Quick Wins)."
      ]
    },
    {
      "stepTitle": "Giai đoạn Ngày 31-60 - Đóng góp & Thực thi (Contribute & Execute)",
      "actions": [
        "Nhân sự mới trực tiếp đảm nhận các đầu việc cốt lõi theo JD dưới sự giám sát định kỳ của quản lý.",
        "Tổ chức buổi đánh giá giữa kỳ (Check-in ngày 45) và đánh giá kết thúc thử việc chính thức (trước ngày 60 đối với vị trí thử việc 60 ngày)."
      ]
    },
    {
      "stepTitle": "Giai đoạn Ngày 61-90 - Tự chủ & Tối ưu (Own & Optimize)",
      "actions": [
        "Nhân sự vận hành độc lập công việc, chịu trách nhiệm hoàn toàn với KPI được giao và đề xuất cải tiến quy trình.",
        "Thực hiện khảo sát mức độ hài lòng về quá trình Onboarding (90-day Pulse Survey) và chốt mục tiêu cho chu kỳ đánh giá tiếp theo."
      ]
    },
    {
      "stepTitle": "Thiết lập cơ chế Check-in và đo lường hiệu quả",
      "actions": [
        "Đặt lịch cố định các buổi họp 1-on-1 vào cuối tuần 1, ngày 30, ngày 45, ngày 60 và ngày 90.",
        "Ghi nhận phản hồi hai chiều để kịp thời hỗ trợ hoặc điều chỉnh mục tiêu nếu có vướng mắc."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 4C của Onboarding: Compliance (Tuân thủ nội quy/giấy tờ) -> Clarification (Làm rõ kỳ vọng công việc) -> Culture (Văn hóa) -> Connection (Kết nối đồng nghiệp).",
    "Đồng bộ pháp lý: Nếu thời gian thử việc là 60 ngày, phải hoàn tất đánh giá đạt/không đạt trước ngày thứ 60; mốc 90 ngày là giai đoạn tăng tốc sau khi đã ký HĐLĐ chính thức.",
    "Tỷ lệ phân bổ thời gian mục tiêu 30-60-90: 30 ngày đầu (70% học hỏi, 30% thực hành); 30 ngày giữa (30% học hỏi, 70% thực thi); 30 ngày cuối (100% làm chủ công việc và tối ưu)."
  ],
  "pitfalls": [
    "Ngày đầu đi làm nhân sự mới chưa có máy tính, chưa có tài khoản hoặc không ai biết để tiếp đón.",
    "Chỉ giao tài liệu tự đọc mà không có lịch trao đổi cụ thể với quản lý hoặc Buddy.",
    "Đợi đến ngày cuối cùng của hạn thử việc mới đánh giá, khiến nhân sự bất ngờ nếu không đạt yêu cầu."
  ],
  "checklist": [
    "Checklist chuẩn bị tiền hội nhập (Pre-boarding) cho HR - IT - Admin - Quản lý.",
    "Bảng lộ trình mục tiêu 30-60-90 ngày chi tiết theo tuần/giai đoạn gắn với KPI cụ thể.",
    "Lịch trình tuần đầu tiên (First Week Schedule) và hướng dẫn vai trò Buddy.",
    "Mẫu câu hỏi Check-in 1-on-1 mốc 30-60-90 ngày và Phiếu khảo sát trải nghiệm Onboarding."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
