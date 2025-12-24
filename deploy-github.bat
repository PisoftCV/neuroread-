@echo off
echo ========================================
echo   神经阅读应用 - GitHub Pages 部署脚本
echo ========================================

:: 检查 Git 是否安装
git --version >nul 2>&1
if errorlevel 1 (
    echo 错误: 请先安装 Git
    echo 下载地址: https://git-scm.com/
    pause
    exit /b 1
)

:: 检查是否已初始化 Git 仓库
if not exist .git (
    echo 初始化 Git 仓库...
    git init
    git add .
    git commit -m "Initial commit: neuroread app"
)

echo.
echo 第一步：检查远程仓库配置
echo ------------------------------
git remote -v >nul 2>&1
if errorlevel 1 (
    echo.
    echo ========================================
    echo 请先配置 GitHub 远程仓库：
    echo 1. 在 GitHub 创建新仓库：neuroread-神经阅读
    echo 2. 复制仓库的 SSH 地址
    echo 3. 执行以下命令：
    echo    git remote add origin 你的仓库地址
    echo    git push -u origin main
    echo ========================================
    pause
    exit /b 1
)

echo.
echo 第二步：推送代码到 GitHub
echo ------------------------------
echo 正在推送代码...
git add .
git commit -m "Deploy neuroread app to GitHub Pages"
git push

if errorlevel 1 (
    echo.
    echo ========================================
    echo 推送失败，请检查：
    echo 1. GitHub 仓库地址是否正确
    echo 2. 是否有推送权限
    echo 3. 网络连接是否正常
    echo ========================================
    pause
    exit /b 1
)

echo.
echo 第三步：启用 GitHub Pages
echo ------------------------------
echo.
echo ========================================
echo 代码推送成功！
echo.
echo 请手动完成以下步骤：
echo 1. 访问你的 GitHub 仓库页面
echo 2. 点击 Settings -> Pages
echo 3. 在 Source 选择：GitHub Actions
echo 4. 等待部署完成（约2-5分钟）
echo 5. 访问：https://你的用户名.github.io/neuroread-神经阅读/
echo ========================================

pause