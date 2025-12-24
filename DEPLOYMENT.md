# 神经阅读应用 - 腾讯云部署指南

## 概述
本项目已配置为支持腾讯云 CloudBase（云开发）平台部署，可以免费使用个人云空间。

## 部署前提条件

### 1. 注册腾讯云账号
- 访问 [腾讯云官网](https://cloud.tencent.com/) 注册账号
- 完成实名认证（个人认证即可）

### 2. 开通云开发 CloudBase 服务
- 登录腾讯云控制台
- 搜索 "云开发" 或访问 [CloudBase 控制台](https://console.cloud.tencent.com/tcb)
- 创建新环境，选择**免费套餐**

### 3. 安装必要工具
- **Node.js** (版本 14+)
- **CloudBase CLI**: 执行 `npm install -g @cloudbase/cli`

## 快速部署步骤

### 方法一：使用一键部署脚本（推荐）
1. 双击运行 `deploy.bat` 文件
2. 按照提示完成部署

### 方法二：手动部署

#### 步骤1：登录腾讯云
```bash
cloudbase login
```

#### 步骤2：配置环境ID
编辑 `cloudbaserc.json` 文件，将 `your-env-id` 替换为你的实际环境ID：
```json
{
  "envId": "你的环境ID"
}
```

#### 步骤3：构建项目
```bash
npm install
npm run build
```

#### 步骤4：部署
```bash
cloudbase hosting deploy dist
```

## 免费套餐说明

腾讯云 CloudBase 免费套餐包含：
- **存储空间**: 5GB
- **流量**: 5GB/月  
- **函数调用**: 20万次/月
- **数据库**: 2GB
- 完全满足个人项目需求

## 部署后访问

部署成功后，你会获得一个类似以下的访问地址：
```
https://你的环境ID.tcloudbaseapp.com
```

可以在 CloudBase 控制台的「静态网站托管」中查看具体地址。

## 注意事项

1. **环境变量**: 如需使用 Gemini API，需要在 CloudBase 控制台的环境变量中设置 `GEMINI_API_KEY`
2. **自定义域名**: 免费套餐支持绑定自定义域名
3. **HTTPS**: 自动启用 HTTPS，无需额外配置
4. **自动续期**: 免费套餐需要每年手动续期一次

## 常见问题

### Q: 部署时提示环境ID错误
A: 确保在 `cloudbaserc.json` 中填写了正确的环境ID

### Q: 网站打开显示空白页
A: 检查构建是否成功，确保 `dist` 目录存在且包含完整文件

### Q: 如何更新网站内容
A: 重新执行构建和部署命令即可更新

## 技术支持

如有部署问题，可参考：
- [腾讯云 CloudBase 文档](https://cloud.tencent.com/document/product/876)
- [CloudBase CLI 使用指南](https://docs.cloudbase.net/cli-v1/intro)