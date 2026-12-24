# smoke.ps1 —— 部署后冒烟脚本：4 项断言（health-200 / db-up / anonymous-302 / student-403），任一失败即报错退出
param(
    [string]$Base = "http://127.0.0.1:18080/score-management"
)
$ErrorActionPreference = "Stop"
$fail = 0

function Check([string]$name, [bool]$ok, [string]$detail) {
    if ($ok) { Write-Host "[PASS] $name  $detail" -ForegroundColor Green }
    else { Write-Host "[FAIL] $name  $detail" -ForegroundColor Red; $script:fail++ }
}

# 1 健康检查：HTTP 200 且数据库为 UP
$h = Invoke-WebRequest "$Base/health" -UseBasicParsing
Check "health-200" ($h.StatusCode -eq 200) "status=$($h.StatusCode)"
Check "db-up" ($h.Content -match "数据库连接正常") "score_management 连接正常"

# 2 未登录访问教师页：应 302 跳登录页
try {
    Invoke-WebRequest "$Base/teacher/score?action=list" -UseBasicParsing -MaximumRedirection 0 | Out-Null
    Check "anonymous-302" $false "未拦截"
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    Check "anonymous-302" ($code -eq 302) "status=$code"
}

# 3 学生越权访问教师页：应 403
$s = $null
Invoke-WebRequest "$Base/login.jsp" -SessionVariable s -UseBasicParsing | Out-Null
Invoke-WebRequest "$Base/login" -Method Post -Body @{username="20230001"; password="123456"} -WebSession $s -UseBasicParsing | Out-Null
try {
    Invoke-WebRequest "$Base/teacher/score?action=list" -WebSession $s -UseBasicParsing | Out-Null
    Check "student-403" $false "越权未被拦截"
} catch {
    $code = $_.Exception.Response.StatusCode.value__
    Check "student-403" ($code -eq 403) "status=$code"
}

if ($fail -gt 0) { Write-Host "冒烟失败项：$fail" -ForegroundColor Red; exit 1 }
Write-Host "全部通过（4/4）" -ForegroundColor Green
