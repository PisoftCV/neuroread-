# 神经阅读应用 - GitHub Pages 部署指南

## 概述
本项目已配置为支持 GitHub Pages 自动部署，完全免费且永久有效。

## 🚀 快速开始（3步完成）

### 第一步：创建 GitHub 仓库
1. 访问 [GitHub](https://github.com) 并登录
2. 点击右上角 "+" -> "New repository"
3. 仓库名称：`neuroread-神经阅读`
4. 选择 "Public"（公开）
5. 勾选 "Add a README file"
6. 点击 "Create repository"

### 第二步：推送代码到 GitHub
1. 双击运行 `deploy-github.bat` 脚本
2. 按照提示配置远程仓库地址
3. 脚本会自动推送代码

### 第三步：启用 GitHub Pages
1. 访问你的仓库页面：`https://github.com/你的用户名/neuroread-神经阅读`
2. 点击 "Settings" 标签
3. 左侧菜单选择 "Pages"
4. 在 "Source" 部分选择 "GitHub Actions"
5. 等待部署完成（约2-5分钟）

## 🌐 访问地址
部署成功后，你的网站地址为：
```
https://你的用户名.github.io/neuroread-神经阅读/
```

## ⚙️ 自动部署配置
项目已配置 GitHub Actions，每次推送代码到 `main` 分支时都会自动重新部署。

## 📁 项目结构说明

### 关键配置文件
- `.github/workflows/deploy.yml` - GitHub Actions 自动部署脚本
- `vite.config.ts` - 构建配置（已适配 GitHub Pages）
- `deploy-github.bat` - 一键部署脚本

### 部署流程
1. **代码推送** → 触发 GitHub Actions
2. **自动构建** → 生成生产版本
3. **部署到 Pages** → 更新网站内容

## 🔧 手动部署命令

如果你更喜欢手动操作：

```bash
# 1. 初始化 Git（如果未初始化）
git init
git add .
git commit -m "Initial commit"

# 2. 添加远程仓库
git remote add origin https://github.com/你的用户名/neuroread-神经阅读.git

# 3. 推送代码
git push -u origin main

# 4. 在 GitHub 启用 Pages（见第三步）
```

## 💡 优势特点

### GitHub Pages 优势
- ✅ **完全免费** - 无任何费用
- ✅ **永久有效** - 无过期问题
- ✅ **自动 HTTPS** - 安全访问
- ✅ **全球 CDN** - 快速加载
- ✅ **自动部署** - 代码推送即更新
- ✅ **自定义域名** - 支持绑定个人域名

### 与腾讯云对比
| 特性 | GitHub Pages | 腾讯云 CloudBase |
|------|-------------|-----------------|
| 费用 | 完全免费 | 免费但需续期 |
| 域名 | 永久有效 | 默认域名每年续期 |
| 部署 | 自动触发 | 手动部署 |
| 流量 | 无限制 | 5GB/月限制 |

## 🛠️ 常见问题

### Q: 部署后网站显示空白
A: 检查 `vite.config.ts` 中的 `base` 配置是否正确，确保与仓库名称匹配

### Q: GitHub Actions 部署失败
A: 检查 Actions 日志，常见原因：
- Node.js 版本不兼容
- 依赖安装失败
- 构建错误

### Q: 如何更新网站内容
A: 只需修改代码并推送到 GitHub，Actions 会自动重新部署

### Q: 支持自定义域名吗？
A: 支持！在仓库 Settings -> Pages 中配置 Custom domain

## 📞 技术支持

- [GitHub Pages 官方文档](https://docs.github.com/pages)
- [GitHub Actions 文档](https://docs.github.com/actions)
- [Vite 部署指南](https://vitejs.dev/guide/static-deploy.html)

## 🎯 下一步

1. 创建 GitHub 仓库
2. 运行 `deploy-github.bat` 
3. 在 GitHub 启用 Pages
4. 访问你的网站！

GitHub Pages 部署比腾讯云更简单稳定，推荐使用！