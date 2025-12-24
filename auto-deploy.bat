@echo off
echo ===========================================
echo 🚀 神经阅读应用 - 自动续期部署脚本
echo ===========================================
echo.

:: 检查 CloudBase CLI 是否安装
tcb --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误：CloudBase CLI 未安装
    echo 正在安装 CloudBase CLI...
    npm install -g @cloudbase/cli
    if errorlevel 1 (
        echo ❌ CloudBase CLI 安装失败
        goto :error
    )
    echo ✅ CloudBase CLI 安装成功
)

echo ✅ CloudBase CLI 已就绪

:: 检查登录状态
echo 🔐 检查登录状态...
tcb env:list >nul 2>&1
if errorlevel 1 (
    echo ⚠️ 需要登录腾讯云，请运行：tcb login
    goto :error
)

echo ✅ 登录状态正常

:: 创建临时构建目录
if not exist "temp_build" mkdir temp_build

:: 复制必要文件到临时目录
copy "index.html" "temp_build\" >nul 2>&1
copy "deploy-simple.html" "temp_build\index.html" >nul 2>&1

:: 部署到 CloudBase
echo 🌩️ 正在部署到腾讯云 CloudBase...
tcb hosting:deploy temp_build -e cloud1-8gk30efae7d87536
if errorlevel 1 (
    echo ❌ 部署失败
    goto :error
)

echo ✅ 部署成功！

:: 清理临时文件
rmdir /s /q temp_build >nul 2>&1

echo.
echo ===========================================
echo 🎉 自动续期部署完成！
echo 📅 默认域名有效期已刷新
echo 🌐 访问地址：https://cloud1-8gk30efae7d87536-*.tcloudbaseapp.com
echo ⏰ 下次自动部署时间：12小时后
echo ===========================================

echo.
echo 💡 建议：
echo 1. 将此脚本设置为 Windows 计划任务（每12小时执行）
echo 2. 或使用 GitHub Actions 实现自动化部署
echo 3. 长期解决方案：绑定自定义域名

goto :end

:error
echo ❌ 部署过程中出现错误
echo 💡 请检查：
echo   - 网络连接是否正常
echo   - CloudBase CLI 是否正确安装
echo   - 腾讯云账号是否正常
echo   - 环境ID是否正确：cloud1-8gk30efae7d87536
pause
exit /b 1

:end
echo.
echo 部署完成时间：%date% %time%
pause