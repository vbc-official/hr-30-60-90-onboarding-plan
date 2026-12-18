import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
