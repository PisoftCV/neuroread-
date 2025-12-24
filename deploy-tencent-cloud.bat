@echo off
echo ====================================
echo 🚀 神经阅读应用 - 腾讯云部署脚本
echo ====================================

:: 检查 Node.js 是否安装
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误：未检测到 Node.js，请先安装 Node.js
    echo 下载地址：https://nodejs.org/
    pause
    exit /b 1
)

echo ✅ Node.js 已安装

:: 检查 CloudBase CLI 是否安装
tcb --version >nul 2>&1
if errorlevel 1 (
    echo 🔧 正在安装 CloudBase CLI...
    npm install -g @cloudbase/cli
    if errorlevel 1 (
        echo ❌ CloudBase CLI 安装失败
        pause
        exit /b 1
    )
    echo ✅ CloudBase CLI 安装成功
) else (
    echo ✅ CloudBase CLI 已安装
)

:: 安装依赖
echo 📦 正在安装项目依赖...
npm install
if errorlevel 1 (
    echo ❌ 依赖安装失败
    pause
    exit /b 1
)
echo ✅ 依赖安装成功

:: 构建项目
echo 🔨 正在构建项目...
npm run build
if errorlevel 1 (
    echo ❌ 构建失败
    pause
    exit /b 1
)
echo ✅ 构建成功

:: 部署到腾讯云
echo 🌩️ 正在部署到腾讯云...
tcb hosting:deploy ./dist -e cloud1-8gk30efae7d87536
if errorlevel 1 (
    echo ❌ 部署失败，请检查 CloudBase 配置
    echo 可能需要重新登录：tcb login
    pause
    exit /b 1
)

echo ====================================
echo 🎉 部署成功！
echo 🌐 访问地址：https://neuroread-8gk30efae7d87536.tcloudbaseapp.com
echo ====================================

pause