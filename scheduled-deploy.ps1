# 神经阅读应用 - 自动续期部署 PowerShell 脚本
# 每12小时自动执行，刷新 CloudBase 域名有效期

Write-Host "===========================================" -ForegroundColor Green
Write-Host "🚀 神经阅读应用 - 自动续期部署脚本" -ForegroundColor Green
Write-Host "===========================================" -ForegroundColor Green
Write-Host ""

# 设置工作目录
$workingDir = "C:\Users\liqic\Desktop\李浩铭学校文件\阅读速度训练\neuroread-神经阅读 (2)"
Set-Location $workingDir

# 检查 CloudBase CLI
Write-Host "🔍 检查 CloudBase CLI..." -ForegroundColor Yellow
$tcbVersion = tcb --version 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ CloudBase CLI 未安装" -ForegroundColor Red
    Write-Host "正在安装 CloudBase CLI..." -ForegroundColor Yellow
    npm install -g @cloudbase/cli
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ CloudBase CLI 安装失败" -ForegroundColor Red
        exit 1
    }
    Write-Host "✅ CloudBase CLI 安装成功" -ForegroundColor Green
} else {
    Write-Host "✅ CloudBase CLI 已就绪: $tcbVersion" -ForegroundColor Green
}

# 检查登录状态
Write-Host "🔐 检查登录状态..." -ForegroundColor Yellow
tcb env:list 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 需要登录腾讯云" -ForegroundColor Red
    Write-Host "请运行: tcb login" -ForegroundColor Yellow
    exit 1
}
Write-Host "✅ 登录状态正常" -ForegroundColor Green

# 创建临时构建目录
$tempDir = "temp_build_$((Get-Date).ToString('yyyyMMdd_HHmmss'))"
if (!(Test-Path $tempDir)) {
    New-Item -ItemType Directory -Path $tempDir | Out-Null
}

# 复制部署文件
Write-Host "📦 准备部署文件..." -ForegroundColor Yellow
Copy-Item "dist\*" $tempDir -Recurse -Force

# 部署到 CloudBase
Write-Host "🌩️ 正在部署到腾讯云 CloudBase..." -ForegroundColor Yellow
tcb hosting:deploy $tempDir -e cloud1-8gk30efae7d87536
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 部署失败" -ForegroundColor Red
    Remove-Item $tempDir -Recurse -Force
    exit 1
}

# 清理临时文件
Remove-Item $tempDir -Recurse -Force

Write-Host ""
Write-Host "===========================================" -ForegroundColor Green
Write-Host "🎉 自动续期部署完成！" -ForegroundColor Green
Write-Host "📅 域名有效期已刷新" -ForegroundColor Cyan
Write-Host "🌐 应用地址: https://cloud1-8gk30efae7d87536-*.tcloudbaseapp.com" -ForegroundColor Cyan
Write-Host "⏰ 部署时间: $(Get-Date)" -ForegroundColor Cyan
Write-Host "⏳ 下次执行: 12小时后" -ForegroundColor Cyan
Write-Host "===========================================" -ForegroundColor Green

# 记录部署日志
$logEntry = "$(Get-Date) - 自动续期部署完成"
Add-Content -Path "deploy.log" -Value $logEntry

Write-Host ""
Write-Host "💡 自动化设置建议:" -ForegroundColor Yellow
Write-Host "1. Windows 任务计划程序 - 每12小时执行此脚本" -ForegroundColor White
Write-Host "2. GitHub Actions - 定时自动部署" -ForegroundColor White
Write-Host "3. 自定义域名 - 永久解决方案" -ForegroundColor White