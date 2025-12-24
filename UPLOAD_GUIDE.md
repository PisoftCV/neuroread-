# 🚀 神经阅读应用 - GitHub 部署指南

## 仓库地址
**https://github.com/PisoftCV/neuroread-**

## 📋 部署步骤（3步完成）

### 第一步：上传文件到 GitHub
1. 访问 [https://github.com/PisoftCV/neuroread-](https://github.com/PisoftCV/neuroread-)
2. 点击 "Add file" → "Upload files"
3. **上传以下文件**（拖拽到上传区域）：

**必须上传的文件：**
- `package.json`
- `vite.config.ts` 
- `index.html`
- `index.tsx`
- `App.tsx`
- `types.ts`
- `constants.ts`
- `tsconfig.json`
- `.github/workflows/deploy.yml`

**上传整个文件夹：**
- `components/` 文件夹

**可选文件（建议上传）：**
- `README.md`
- `GITHUB_DEPLOYMENT.md`
- `package-lock.json`

### 第二步：启用 GitHub Pages
1. 在仓库页面点击 "Settings"
2. 左侧选择 "Pages"
3. 在 "Source" 选择 "GitHub Actions"
4. 等待部署完成（约2-5分钟）

### 第三步：访问网站
部署成功后访问：
```
https://pisoftcv.github.io/neuroread-/
```

## ⚡ 自动部署说明
项目已配置 GitHub Actions，每次更新代码都会自动重新部署。

## 📁 文件说明

### 核心文件
- `package.json` - 项目配置和依赖
- `vite.config.ts` - 构建配置（已适配 GitHub Pages）
- `.github/workflows/deploy.yml` - 自动部署脚本

### 源代码
- `App.tsx` - 主应用组件
- `components/` - 所有功能组件
- `index.html` - 入口页面

## 🎯 立即开始

1. **现在**就访问你的 GitHub 仓库
2. **上传**上面列出的文件
3. **启用** GitHub Pages
4. **等待**自动部署完成
5. **访问**你的网站！

## 💡 提示
- 上传时确保文件夹结构保持不变
- 如果遇到问题，检查 GitHub Actions 日志
- 部署完成后，网站将永久免费运行

**部署完成后，你的神经阅读应用就可以通过互联网访问了！**