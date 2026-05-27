# Electronic-Commerce Skills 安装脚本 (Windows PowerShell)
# 用法：iwr https://raw.githubusercontent.com/zhangfac-888/Electronic-Commerce/main/install.ps1 | iex

$ErrorActionPreference = "Stop"
$RepoOwner = "zhangfac-888"
$RepoName  = "Electronic-Commerce"
$Branch    = "main"

# 自动检测 Claude skills 目录
$ClaudeSkillsDir = Join-Path $env:USERPROFILE ".claude\skills"
if (-not (Test-Path $ClaudeSkillsDir)) {
    New-Item -ItemType Directory -Path $ClaudeSkillsDir -Force | Out-Null
    Write-Host "[创建] $ClaudeSkillsDir"
}

# 下载仓库 zip
$ZipUrl  = "https://github.com/$RepoOwner/$RepoName/archive/refs/heads/$Branch.zip"
$TmpZip  = Join-Path $env:TEMP "ec-skills.zip"
$TmpDir  = Join-Path $env:TEMP "ec-skills-extract"

Write-Host ""
Write-Host "📦 下载中: $ZipUrl"
try {
    Invoke-WebRequest -Uri $ZipUrl -OutFile $TmpZip -UseBasicParsing
} catch {
    Write-Host "❌ GitHub 下载失败，尝试 jsDelivr 镜像..."
    $ZipUrl = "https://cdn.jsdelivr.net/gh/$RepoOwner/$RepoName@$Branch/install.ps1"
    Write-Host "  jsDelivr 不支持下载整个 zip，请检查网络或科学上网后重试。"
    exit 1
}

# 解压
if (Test-Path $TmpDir) { Remove-Item $TmpDir -Recurse -Force }
Expand-Archive -Path $TmpZip -DestinationPath $TmpDir -Force

# 找到 skills/ 子目录
$ExtractedRoot = Get-ChildItem $TmpDir -Directory | Select-Object -First 1
$SkillsSource  = Join-Path $ExtractedRoot.FullName "skills"

if (-not (Test-Path $SkillsSource)) {
    Write-Host "❌ 仓库结构不对，没找到 skills/ 目录"
    exit 1
}

# 复制每个 Skill 到 Claude skills 目录
$Installed = @()
Get-ChildItem $SkillsSource -Directory | ForEach-Object {
    $Dest = Join-Path $ClaudeSkillsDir $_.Name
    if (Test-Path $Dest) {
        Write-Host "⚠️  已存在，覆盖: $($_.Name)"
        # 保留用户的经验库不被覆盖
        $UserDataBackup = Join-Path $env:TEMP "ec-skills-user-data-$($_.Name).bak"
        $UserDataPath = Join-Path $Dest "data"
        if (Test-Path $UserDataPath) {
            Copy-Item $UserDataPath $UserDataBackup -Recurse -Force
        }
        Remove-Item $Dest -Recurse -Force
    }
    Copy-Item $_.FullName $Dest -Recurse -Force

    # 如有备份的经验库，恢复（保留用户积累的数据）
    $UserDataBackup = Join-Path $env:TEMP "ec-skills-user-data-$($_.Name).bak"
    if (Test-Path $UserDataBackup) {
        Remove-Item (Join-Path $Dest "data") -Recurse -Force
        Copy-Item $UserDataBackup (Join-Path $Dest "data") -Recurse -Force
        Remove-Item $UserDataBackup -Recurse -Force
        Write-Host "  └─ 已保留经验库数据"
    }
    $Installed += $_.Name
}

# 清理
Remove-Item $TmpZip -Force
Remove-Item $TmpDir -Recurse -Force

Write-Host ""
Write-Host "✅ 安装完成，共 $($Installed.Count) 个 Skill："
foreach ($name in $Installed) {
    Write-Host "   • $name"
}
Write-Host ""
Write-Host "📍 安装位置: $ClaudeSkillsDir"
Write-Host ""
Write-Host "用法：在 Claude Code 里说「写详情页 / 详情页诊断」即可调用。"
Write-Host "更多信息：https://github.com/$RepoOwner/$RepoName"
