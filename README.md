# Amazon订单自动化助手 - 官方网站

🚀 专业的跨境电商订单管理解决方案官网

## 项目概述

这是Amazon订单自动化助手的官方网站，专门为腾讯文档API申请而设计。网站展示了我们在跨境电商自动化领域的专业能力和解决方案。

## 🌟 特性

- **现代化设计**：响应式设计，支持多设备访问
- **专业展示**：突出科技感和跨境电商业务
- **性能优化**：快速加载，优秀的用户体验
- **SEO友好**：搜索引擎优化，便于发现

## 📁 项目结构

```
txdoc-website/
├── index.html              # 主页面
├── css/
│   └── style.css           # 主样式文件
├── js/
│   └── main.js            # 主JavaScript文件
├── images/
│   ├── logo.svg           # SVG格式Logo
│   ├── logo.png           # PNG格式Logo
│   ├── hero-dashboard.png # 仪表板预览图
│   └── solution-global.png# 全球解决方案图
├── config.json            # 配置文件
├── deploy.sh              # 部署脚本
├── create_images.html     # 图片生成工具
└── README.md             # 项目说明
```

## 🚀 部署指南

### 方法一：自动部署（推荐）

```bash
# 1. 赋予执行权限
chmod +x deploy.sh

# 2. 运行部署脚本
sudo ./deploy.sh
```

### 方法二：手动部署

```bash
# 1. 创建目录
sudo mkdir -p /usr/local/var/www/txdoc

# 2. 复制文件
sudo cp -r ./* /usr/local/var/www/txdoc/

# 3. 配置Nginx
sudo cp nginx.conf /usr/local/etc/nginx/servers/txdoc.conf

# 4. 重启Nginx
sudo nginx -s reload
```

## 🔧 配置说明

### 域名配置

在 `config.json` 中修改以下配置：

```json
{
  "deployment": {
    "domain": "milo.ogskippy.com",
    "subdirectory": "/txdoc",
    "callback_urls": [
      "https://milo.ogskippy.com/txdoc/callback",
      "https://milo.ogskippy.com/txdoc/auth/callback"
    ]
  }
}
```

### Nginx配置要点

- **静态文件**：直接由Nginx服务
- **API回调**：代理到本地5002端口
- **安全设置**：包含基础安全头
- **缓存策略**：静态资源长期缓存

## 📋 腾讯文档API申请信息

### 应用基本信息

- **应用名称**：Amazon订单自动化助手
- **英文名称**：Amazon Order Automation Assistant
- **应用简介**：一款专为电商从业者设计的订单管理自动化工具。支持Amazon订单信息的智能提取、批量处理和文档自动填写，大幅提升工作效率。
- **应用官网**：https://milo.ogskippy.com/txdoc

### 授权回调域

```
https://milo.ogskippy.com/txdoc/callback
```

### 应用类目

- **一级类目**：办公协作
- **二级类目**：文档管理

### 申请说明

```
我们开发的Amazon订单自动化助手需要接入腾讯文档API实现以下功能：
1. 自动将解析的订单信息同步到指定的腾讯文档表格
2. 批量更新订单状态和处理进度
3. 生成订单统计报告并自动填入模板

该应用主要服务于电商运营人员，通过API可以显著提升订单处理效率，减少手动录入错误。我们承诺严格遵守API使用规范，保护用户数据安全。
```

## 🎨 图片资源

### 生成应用图标

1. 打开 `create_images.html`
2. 右键保存生成的Canvas图像：
   - `logo.png` (120x120)
   - `hero-dashboard.png` (500x300)
   - `solution-global.png` (400x250)
3. 将图片放入 `images/` 目录

### Logo说明

- **主色调**：渐变蓝紫色 (#667eea → #764ba2)
- **设计元素**：勾选标记 + 文档图标
- **寓意**：高效、准确的订单处理

## 🔒 安全配置

### HTTPS设置

```bash
# 安装certbot
brew install certbot

# 申请SSL证书
sudo certbot --nginx -d milo.ogskippy.com
```

### 安全头设置

网站已配置以下安全头：
- X-Frame-Options
- X-XSS-Protection
- X-Content-Type-Options
- Referrer-Policy
- Content-Security-Policy

## 📊 性能优化

- **静态资源缓存**：1年有效期
- **图片优化**：SVG格式Logo，WebP支持
- **代码压缩**：CSS和JS最小化
- **CDN友好**：适合CDN分发

## 🚀 CI/CD部署

### GitHub Actions（可选）

```yaml
name: Deploy Website
on:
  push:
    branches: [ main ]
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    - name: Deploy to server
      run: |
        scp -r ./* milo@milo.ogskippy.com:/usr/local/var/www/txdoc/
        ssh user@server 'sudo nginx -s reload'
```

## 🐛 故障排除

### 常见问题

1. **Nginx启动失败**
   ```bash
   # 检查配置语法
   nginx -t

   # 查看错误日志
   tail -f /usr/local/var/log/nginx/error.log
   ```

2. **权限问题**
   ```bash
   # 修复文件权限
   sudo chown -R www-data:www-data /usr/local/var/www/txdoc
   sudo chmod -R 755 /usr/local/var/www/txdoc
   ```

3. **端口占用**
   ```bash
   # 检查端口占用
   lsof -i :80
   lsof -i :5002
   ```

## 📞 支持与联系

- **网站**：https://milo.ogskippy.com/txdoc
- **邮箱**：juicemilobot@gmail.com
- **文档**：查看项目README

## 📄 许可证

本项目仅供Amazon订单自动化助手官方使用。

---

**🎯 Amazon订单自动化助手官网 - 让跨境电商订单管理更智能！**