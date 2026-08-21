# Codex 中文 Skills 包一键安装脚本 (Windows PowerShell)
$ErrorActionPreference = "Stop"

$RepoUrl = "https://github.com/wht0224/codex-chinese-skills.git"
$TmpDir = Join-Path $env:TEMP ("codex-chinese-skills-" + [guid]::NewGuid().ToString("N"))

Write-Host "==> 克隆 codex-chinese-skills ..." -ForegroundColor Cyan
git clone --depth 1 $RepoUrl $TmpDir

$SkillsSrc = Join-Path $TmpDir ".codex\skills"
$DestDir = if ($env:CODEX_SKILLS_DIR) { $env:CODEX_SKILLS_DIR } else { Join-Path $env:USERPROFILE ".codex\skills" }

Write-Host "==> 安装到 $DestDir" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $DestDir | Out-Null

Get-ChildItem -Directory $SkillsSrc | ForEach-Object {
    $dest = Join-Path $DestDir $_.Name
    if (Test-Path $dest) {
        Write-Host "    - $($_.Name) (已存在，跳过；如需覆盖请先手动删除 $dest)" -ForegroundColor Yellow
    } else {
        Copy-Item $_.FullName $dest -Recurse
        Write-Host "    - $($_.Name) ok" -ForegroundColor Green
    }
}

Remove-Item $TmpDir -Recurse -Force
Write-Host ""
Write-Host "完成！请重启 Codex 或新开会话以加载 skills。" -ForegroundColor Green
