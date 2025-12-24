# 🌐 神经阅读应用 - 自定义域名配置指南

## 📋 问题分析

**当前状态：默认域名限制**
- 有效期：2025-12-24 20:03:59
- 访问频率限制
- 功能缺失风险
- 稳定性风险

## 🚀 解决方案一：绑定自定义域名（推荐）

### 步骤1：购买域名
推荐平台：
- **腾讯云 DNSPod**：价格实惠，与 CloudBase 无缝集成
- **阿里云万网**：国内知名品牌
- **Namecheap**：国际平台，价格透明

### 步骤2：域名备案（中国大陆）
**必须步骤：**
1. 在域名服务商处提交备案申请
2. 准备个人身份证照片
3. 等待审核（约7-20个工作日）
4. 备案成功后绑定域名

### 步骤3：配置 CloudBase 域名
```bash
# 在 CloudBase 控制台操作
tcb domain:create yourdomain.com
```

## ⚡ 解决方案二：自动续期部署

### 创建自动部署脚本
```bash
# auto-deploy.bat
@echo off
echo 自动部署脚本 - 每12小时执行一次

# 重新部署以刷新默认域名
tcb hosting:deploy dist -e cloud1-8gk30efae7d87536

echo 部署完成，域名有效期已刷新
```

### 使用 GitHub Actions 自动部署
```yaml
# .github/workflows/auto-deploy.yml
name: Auto Deploy to CloudBase

on:
  schedule:
    - cron: '0 */12 * * *'  # 每12小时执行一次
  workflow_dispatch:  # 手动触发

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '18'
      - run: npm install -g @cloudbase/cli
      - run: tcb login --apiKeyId ${{ secrets.TENCENT_API_KEY_ID }} --apiKey ${{ secrets.TENCENT_API_KEY }}
      - run: tcb hosting:deploy dist -e cloud1-8gk30efae7d87536
```

## 💡 解决方案三：多环境轮换

### 创建多个环境
```bash
# 创建备用环境
tcb env:create neuroread-backup
```

### 轮换部署脚本
```javascript
// deploy-rotator.js
const environments = [
  'cloud1-8gk30efae7d87536',
  'neuroread-backup-xxxxx'
];

// 根据时间自动选择环境
function getCurrentEnv() {
  const now = new Date();
  const hour = now.getHours();
  return environments[hour % 2]; // 每12小时切换
}
```

## 🎯 立即行动建议

### 短期方案（立即生效）
1. **配置自动部署**：使用上面的 GitHub Actions 方案
2. **设置定时任务**：Windows 任务计划程序
3. **监控域名状态**：定期检查有效期

### 长期方案（推荐）
1. **购买域名**：选择 .com 或 .cn 域名
2. **提交备案**：立即开始备案流程
3. **绑定域名**：备案成功后配置

## 📊 成本分析

| 方案 | 成本 | 稳定性 | 维护难度 |
|------|------|--------|----------|
| 自定义域名 | 域名费(¥50-100/年) | ⭐⭐⭐⭐⭐ | ⭐⭐ |
| 自动续期 | 免费 | ⭐⭐⭐ | ⭐⭐⭐ |
| 多环境轮换 | 免费 | ⭐⭐⭐⭐ | ⭐⭐⭐⭐ |

## 🔧 技术实现细节

### 自动续期原理
- CloudBase 默认域名在每次新部署时刷新有效期
- 通过定时部署保持域名持续可用
- 无需人工干预，全自动运行

### 自定义域名优势
- 无访问频率限制
- 无功能缺失
- 品牌专业化
- SEO 友好

## 🚀 立即开始

### 选择方案一（自定义域名）
1. 访问腾讯云购买域名
2. 提交备案申请
3. 等待备案审核
4. 绑定域名到 CloudBase

### 选择方案二（自动续期）
1. 配置 GitHub Actions
2. 设置腾讯云 API 密钥
3. 启用自动部署
4. 监控部署状态

**建议优先选择方案一，这是最稳定可靠的长期解决方案！**