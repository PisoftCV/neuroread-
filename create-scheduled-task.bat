@echo off
echo ===========================================
echo 🚀 神经阅读应用 - 自动续期任务创建脚本
echo ===========================================
echo.

:: 检查 PowerShell 版本
powershell -Command "$PSVersionTable.PSVersion" >nul 2>&1
if errorlevel 1 (
    echo ❌ PowerShell 不可用，无法创建定时任务
    goto :error
)

echo ✅ PowerShell 可用
echo.

:: 创建 PowerShell 脚本执行命令
set "psScript=C:\Users\liqic\Desktop\李浩铭学校文件\阅读速度训练\neuroread-神经阅读 (2)\scheduled-deploy.ps1"
set "taskName=NeuroReadAutoDeploy"
set "taskDescription=神经阅读应用自动续期部署 - 每12小时执行"

:: 创建任务计划程序命令
set "createTaskCommand=schtasks /create /tn "%taskName%" /tr "powershell.exe -ExecutionPolicy Bypass -File \"%psScript%\"" /sc hourly /mo 12 /f"

echo 📋 任务配置信息：
echo   任务名称：%taskName%
echo   任务描述：%taskDescription%
echo   执行频率：每12小时
echo   脚本路径：%psScript%
echo.

echo ⚠️  即将创建 Windows 定时任务
echo    需要管理员权限
echo.
pause

:: 以管理员权限运行任务创建
echo 🔐 正在创建定时任务...
%createTaskCommand%
if errorlevel 1 (
    echo ❌ 任务创建失败，可能需要管理员权限
    echo.
    echo 💡 解决方案：
    echo   1. 以管理员身份运行此脚本
    echo   2. 或手动创建任务计划程序
    goto :error
)

echo ✅ 定时任务创建成功！
echo.

:: 显示任务信息
echo 📊 任务详情：
schtasks /query /tn "%taskName%" /fo list
echo.

echo ===========================================
echo 🎉 自动续期部署配置完成！
echo ===========================================
echo.

echo 💡 管理定时任务：
echo   查看任务：schtasks /query /tn "%taskName%"
echo   运行任务：schtasks /run /tn "%taskName%"
echo   删除任务：schtasks /delete /tn "%taskName%" /f
echo.

echo ⏰ 下次自动执行时间：12小时后
echo 📅 当前时间：%date% %time%
echo.

pause
goto :end

:error
echo ❌ 自动续期配置失败
echo 💡 请手动设置 Windows 任务计划程序：
echo   1. 搜索"任务计划程序"
echo   2. 创建基本任务
echo   3. 名称：NeuroReadAutoDeploy
echo   4. 触发器：每天，每12小时
echo   5. 操作：启动程序 powershell.exe
echo   6. 参数：-ExecutionPolicy Bypass -File "C:\Users\liqic\Desktop\李浩铭学校文件\阅读速度训练\neuroread-神经阅读 (2)\scheduled-deploy.ps1"
echo.
pause
exit /b 1

:end