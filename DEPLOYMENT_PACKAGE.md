# 🚀 神经阅读应用 - 完整部署包

## 📦 部署文件清单

### 核心文件（必须上传）
1. **`index.html`** - 主页面（已修复）
2. **`index.tsx`** - React 入口文件
3. **`App.tsx`** - 主应用组件
4. **`types.ts`** - 类型定义
5. **`constants.ts`** - 常量配置
6. **`package.json`** - 项目配置
7. **`vite.config.ts`** - 构建配置
8. **`tsconfig.json`** - TypeScript 配置

### 组件文件（必须上传）
9. **`components/ChunkingDrill.tsx`** - 分块阅读组件
10. **`components/RSVPReader.tsx`** - RSVP 阅读器
11. **`components/SchulteTable.tsx`** - 舒尔特表
12. **`components/VisualPacer.tsx`** - 视觉节拍器
13. **`components/WCPMTest.tsx`** - WCPM 测试

### 配置文件（必须上传）
14. **`.github/workflows/deploy.yml`** - GitHub Actions 部署脚本
15. **`cloudbaserc.json`** - 腾讯云配置

### 部署脚本（可选）
16. **`deploy-tencent-cloud.bat`** - 腾讯云一键部署
17. **`deploy-github.bat`** - GitHub 部署脚本

## 🎯 立即部署方案

### 方案一：GitHub Pages（推荐）
**步骤：**
1. 访问 https://github.com/PisoftCV/neuroread-
2. 上传上述所有文件
3. 在 Settings → Pages 中启用 GitHub Actions
4. 访问：https://pisoftcv.github.io/neuroread-/

### 方案二：腾讯云 CloudBase（国内访问快）
**步骤：**
1. 确保腾讯云账号已实名认证
2. 双击运行 `deploy-tencent-cloud.bat`
3. 访问：https://neuroread-8gk30efae7d87536.tcloudbaseapp.com

## 🔧 构建问题解决方案

如果遇到构建错误，可以直接使用以下替代方案：

### 替代方案：直接部署源代码
1. 上传所有 `.tsx` 和 `.ts` 文件
2. 使用 GitHub Pages 或腾讯云静态托管
3. 配置正确的构建命令

## 📱 应用功能预览

✅ **RSVP 阅读器** - 快速序列视觉呈现  
✅ **视觉节拍器** - 引导阅读节奏  
✅ **舒尔特表** - 注意力训练  
✅ **分块阅读训练** - 提高阅读效率  
✅ **WCPM 测试** - 阅读速度评估  

## 🎉 部署完成后的访问地址

- **GitHub Pages**: https://pisoftcv.github.io/neuroread-/
- **腾讯云**: https://neuroread-8gk30efae7d87536.tcloudbaseapp.com

**现在就开始部署吧！**