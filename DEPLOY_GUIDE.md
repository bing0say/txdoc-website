# 🚀 Mac Mini 一键部署指南

## 快速部署（推荐）

在您的 Mac Mini 上执行以下命令：

```bash
# 方法1：一键部署（推荐）
bash <(curl -s https://raw.githubusercontent.com/bing0say/amazon-otp-private/main/txdoc-website/quick_deploy.sh)

# 方法2：手动克隆部署
cd /tmp
git clone https://github.com/bing0say/amazon-otp-private.git
cd amazon-otp-private/txdoc-website
chmod +x deploy.sh
sudo ./deploy.sh
```

**就是这么简单！** 🎉

## 部署后验证

### 1. 检查网站是否正常
```bash
# 在Mac Mini上测试
curl http://localhost/txdoc/

# 或在浏览器访问
open http://milo.ogskippy.com/txdoc
```

### 2. 检查服务状态
```bash
# 检查Nginx状态
brew services list | grep nginx

# 检查端口监听
lsof -i :80
lsof -i :5002
```

## 目录结构

部署后的文件位置：
```
/usr/local/var/www/txdoc/          # 网站文件
/usr/local/etc/nginx/servers/      # Nginx配置
/usr/local/var/log/nginx/          # 访问日志
```

## 腾讯文档API申请信息

部署完成后，您可以使用以下信息申请腾讯文档API：

- **应用官网**: https://milo.ogskippy.com/txdoc
- **授权回调域**: https://milo.ogskippy.com/txdoc/callback
- **应用名称**: Amazon订单自动化助手
- **应用简介**: 在首页查看完整描述

## 故障排除

### 如果部署失败：

1. **权限问题**：
   ```bash
   sudo chown -R $(whoami):staff /usr/local/var/www/
   ```

2. **Nginx配置错误**：
   ```bash
   nginx -t  # 测试配置
   tail -f /usr/local/var/log/nginx/error.log  # 查看错误
   ```

3. **端口冲突**：
   ```bash
   # 检查80端口是否被占用
   sudo lsof -i :80
   # 如需要，停止其他服务
   ```

### 手动重启服务

```bash
# 重启Nginx
brew services restart nginx

# 或使用系统命令
sudo nginx -s reload
```

## 更新网站

当需要更新网站时：

```bash
cd /tmp/amazon-otp-private/txdoc-website
git pull origin main
sudo ./deploy.sh
```

## 连接 Amazon OTP 服务

确保您的 Amazon OTP 主服务运行在 5002 端口：

```bash
cd /path/to/amazon_otp
source .venv/bin/activate
python optimized_main.py
```

Nginx 会自动将 `/txdoc/callback` 请求代理到您的服务。

---

**🎯 一切就绪！您的专业官网已部署完成，可以开始申请腾讯文档API了！**