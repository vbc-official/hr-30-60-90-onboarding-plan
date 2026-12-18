<#
.SYNOPSIS
PowerShell runner for standalone skill repository hr-30-60-90-onboarding-plan.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hr-30-60-90-onboarding-plan'
)

$ErrorActionPreference = 'Stop'
$SkillId = '070'
$SkillSlug = 'hr-30-60-90-onboarding-plan'
$RepoUrl = 'https://github.com/vbc-official/hr-30-60-90-onboarding-plan.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin vị trí và cấp bậc'; Detail = 'Chức danh, phòng ban, người quản lý trực tiếp và người hướng dẫn đồng hành (Buddy).' },
    @{ Field = 'Mục tiêu kỳ vọng trong thời gian thử việc'; Detail = 'Các đầu việc cần nắm vững và kết quả cần bàn giao ở mốc 30, 60 và 90 ngày.' },
    @{ Field = 'Tài liệu và hệ thống nội bộ'; Detail = 'Sổ tay nhân viên, Nội quy lao động, tài khoản email, ERP/CRM, quy trình làm việc cần đào tạo.' },
    @{ Field = 'Các bên liên quan cần kết nối'; Detail = 'Danh sách các phòng ban/cá nhân nhân sự mới cần gặp gỡ làm quen trong tuần đầu.' }
)
$Checklist = @(
    'Checklist chuẩn bị tiền hội nhập (Pre-boarding) cho HR - IT - Admin - Quản lý.',
    'Bảng lộ trình mục tiêu 30-60-90 ngày chi tiết theo tuần/giai đoạn gắn với KPI cụ thể.',
    'Lịch trình tuần đầu tiên (First Week Schedule) và hướng dẫn vai trò Buddy.',
    'Mẫu câu hỏi Check-in 1-on-1 mốc 30-60-90 ngày và Phiếu khảo sát trải nghiệm Onboarding.'
)

$WorkflowSteps = @(
    @{ Step = 'Giai đoạn Tiền hội nhập (Pre-boarding: Trước ngày nhận việc)'; Actions = @('Gửi email chào mừng kèm lịch trình tuần đầu tiên, hướng dẫn trang phục, gửi xe và hồ sơ cần mang theo.', 'Chuẩn bị sẵn bàn làm việc, máy tính, tài khoản hệ thống, thẻ ra vào và phân công Buddy trước ngày nhân sự đến.') },
    @{ Step = 'Giai đoạn 30 ngày đầu tiên - Học hỏi & Hòa nhập (Learn & Integrate)'; Actions = @('Hoàn tất đào tạo Nội quy lao động, văn hóa công ty, chính sách HR, an toàn bảo mật thông tin và các công cụ làm việc.', 'Thực hiện các buổi 1-on-1 với quản lý, Buddy và gặp gỡ các phòng ban liên quan; hoàn thành các nhiệm vụ làm quen quy mô nhỏ (Quick Wins).') },
    @{ Step = 'Giai đoạn Ngày 31-60 - Đóng góp & Thực thi (Contribute & Execute)'; Actions = @('Nhân sự mới trực tiếp đảm nhận các đầu việc cốt lõi theo JD dưới sự giám sát định kỳ của quản lý.', 'Tổ chức buổi đánh giá giữa kỳ (Check-in ngày 45) và đánh giá kết thúc thử việc chính thức (trước ngày 60 đối với vị trí thử việc 60 ngày).') },
    @{ Step = 'Giai đoạn Ngày 61-90 - Tự chủ & Tối ưu (Own & Optimize)'; Actions = @('Nhân sự vận hành độc lập công việc, chịu trách nhiệm hoàn toàn với KPI được giao và đề xuất cải tiến quy trình.', 'Thực hiện khảo sát mức độ hài lòng về quá trình Onboarding (90-day Pulse Survey) và chốt mục tiêu cho chu kỳ đánh giá tiếp theo.') },
    @{ Step = 'Thiết lập cơ chế Check-in và đo lường hiệu quả'; Actions = @('Đặt lịch cố định các buổi họp 1-on-1 vào cuối tuần 1, ngày 30, ngày 45, ngày 60 và ngày 90.', 'Ghi nhận phản hồi hai chiều để kịp thời hỗ trợ hoặc điều chỉnh mục tiêu nếu có vướng mắc.') }
)
$Rules = @(
    'Nguyên tắc 4C của Onboarding: Compliance (Tuân thủ nội quy/giấy tờ) -> Clarification (Làm rõ kỳ vọng công việc) -> Culture (Văn hóa) -> Connection (Kết nối đồng nghiệp).',
    'Đồng bộ pháp lý: Nếu thời gian thử việc là 60 ngày, phải hoàn tất đánh giá đạt/không đạt trước ngày thứ 60; mốc 90 ngày là giai đoạn tăng tốc sau khi đã ký HĐLĐ chính thức.',
    'Tỷ lệ phân bổ thời gian mục tiêu 30-60-90: 30 ngày đầu (70% học hỏi, 30% thực hành); 30 ngày giữa (30% học hỏi, 70% thực thi); 30 ngày cuối (100% làm chủ công việc và tối ưu).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết kế lộ trình hội nhập nhân sự mới 30-60-90 ngày'
            Category = 'Nhân sự, Lao động, Lương & BHXH 2026'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
