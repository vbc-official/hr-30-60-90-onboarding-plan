#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="070"
SKILL_SLUG="hr-30-60-90-onboarding-plan"
REPO_URL="https://github.com/vbc-official/hr-30-60-90-onboarding-plan.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin vị trí và cấp bậc" "Chức danh, phòng ban, người quản lý trực tiếp và người hướng dẫn đồng hành (Buddy)."
  printf '  - %s: %s\n' "Mục tiêu kỳ vọng trong thời gian thử việc" "Các đầu việc cần nắm vững và kết quả cần bàn giao ở mốc 30, 60 và 90 ngày."
  printf '  - %s: %s\n' "Tài liệu và hệ thống nội bộ" "Sổ tay nhân viên, Nội quy lao động, tài khoản email, ERP/CRM, quy trình làm việc cần đào tạo."
  printf '  - %s: %s\n' "Các bên liên quan cần kết nối" "Danh sách các phòng ban/cá nhân nhân sự mới cần gặp gỡ làm quen trong tuần đầu."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Checklist chuẩn bị tiền hội nhập (Pre-boarding) cho HR - IT - Admin - Quản lý."
  printf '%s\n' "2. [ ] Bảng lộ trình mục tiêu 30-60-90 ngày chi tiết theo tuần/giai đoạn gắn với KPI cụ thể."
  printf '%s\n' "3. [ ] Lịch trình tuần đầu tiên (First Week Schedule) và hướng dẫn vai trò Buddy."
  printf '%s\n' "4. [ ] Mẫu câu hỏi Check-in 1-on-1 mốc 30-60-90 ngày và Phiếu khảo sát trải nghiệm Onboarding."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
