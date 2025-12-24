@echo off
echo ========================================
echo   腾讯云 CloudBase 环境初始化脚本
echo ========================================

echo.
echo 第一步：检查 CloudBase CLI
echo ------------------------------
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

echo.
echo 第二步：登录腾讯云
echo ------------------------------
echo 请在弹出的浏览器窗口中登录腾讯云账号...
cloudbase login
if errorlevel 1 (
    echo 错误: 登录失败，请检查网络连接
    pause
    exit /b 1
)

echo.
echo 第三步：创建 CloudBase 环境
echo ------------------------------
echo 正在创建 CloudBase 环境...
cloudbase env:create neuroread-env
if errorlevel 1 (
    echo.
    echo ========================================
    echo 环境创建失败，请手动创建：
    echo 1. 访问 https://console.cloud.tencent.com/tcb
    echo 2. 点击"新建环境"
    echo 3. 环境名称填写: neuroread-env
    echo 4. 选择"免费套餐"
    echo 5. 等待环境初始化完成
    echo ========================================
    pause
    exit /b 1
)

echo.
echo 第四步：获取环境ID
echo ------------------------------
echo 正在获取环境信息...
cloudbase env:list > env_info.txt 2>&1
if errorlevel 1 (
    echo 请手动查看环境列表: cloudbase env:list
    echo 然后修改 cloudbaserc.json 中的 envId
    pause
    exit /b 1
)

echo.
echo ========================================
echo 环境创建成功！
echo 请执行以下步骤：
echo 1. 查看 env_info.txt 文件获取环境ID
echo 2. 修改 cloudbaserc.json 中的 envId
echo 3. 运行 deploy.bat 进行部署
echo ========================================

pause