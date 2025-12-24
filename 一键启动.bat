@echo off
setlocal
cd /d "%~dp0"

title NeuroRead 启动器

echo ==========================================
echo        NeuroRead 神经阅读启动器
echo ==========================================
echo.

REM 检查 Node.js 是否安装
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Node.js 环境。
    echo 请先安装 Node.js (https://nodejs.org/) 后再运行此程序。
    echo.
    pause
    exit /b 1
)

REM 检查 node_modules 是否存在，不存在则安装
if not exist "node_modules" (
    echo [信息] 首次运行，正在安装依赖...
    echo 这可能需要几分钟时间，请耐心等待。
    call npm install
    if %errorlevel% neq 0 (
        echo [错误] 依赖安装失败。请检查网络连接或 NPM 配置。
        pause
        exit /b 1
    )
    echo [成功] 依赖安装完成。
    echo.
)

echo [信息] 正在启动应用程序...
echo 浏览器将自动打开。如果未打开，请手动访问 http://localhost:3000
echo.
echo 按 Ctrl+C 可停止服务。
echo.

call npm run dev

pause
