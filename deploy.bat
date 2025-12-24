@echo off
echo ========================================
echo   神经阅读应用 - 腾讯云部署脚本
echo ========================================

:: 检查 Node.js 是否安装
node --version >nul 2>&1
if errorlevel 1 (
    echo 错误: 请先安装 Node.js
    pause
    exit /b 1
)

:: 检查 CloudBase CLI 是否安装
cloudbase --version >nul 2>&1
if errorlevel 1 (
    echo 安装 CloudBase CLI...
    npm install -g @cloudbase/cli
    if errorlevel 1 (
        echo 错误: CloudBase CLI 安装失败
        pause
        exit /b 1
    )
)

:: 安装依赖
echo 正在安装依赖...
npm install
if errorlevel 1 (
    echo 错误: 依赖安装失败
    pause
    exit /b 1
)

:: 构建项目
echo 正在构建项目...
npm run build
if errorlevel 1 (
    echo 错误: 项目构建失败
    pause
    exit /b 1
)

:: 部署到腾讯云
echo 正在部署到腾讯云 CloudBase...
cloudbase hosting deploy dist -e your-env-id

if errorlevel 1 (
    echo.
    echo ========================================
    echo 部署失败，请手动执行以下步骤：
    echo 1. 确保已登录腾讯云: cloudbase login
    echo 2. 修改 cloudbaserc.json 中的 envId
    echo 3. 手动执行: cloudbase hosting deploy dist
    echo ========================================
    pause
    exit /b 1
) else (
    echo.
    echo ========================================
    echo 部署成功！
    echo 请访问您的网站查看效果
    echo ========================================
)

pause