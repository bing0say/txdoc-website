# 🚀 Mac Mini 一键部署 - 快速开始

## 立即部署

在您的 Mac Mini 终端中运行以下命令：

```bash
bash <(curl -s https://raw.githubusercontent.com/bing0say/amazon-otp-private/main/txdoc-website/quick_deploy.sh)
```

## 预期结果

部署完成后，您可以访问：
- **本地访问**: http://localhost/txdoc/
- **外网访问**: https://milo.ogskippy.com/txdoc/

## 如果遇到问题

### 1. 网络问题
```bash
# 如果 curl 失败，先测试网络
curl -I https://raw.githubusercontent.com/bing0say/amazon-otp-private/main/txdoc-website/quick_deploy.sh
```

### 2. 权限问题
```bash
# 如果提示权限不足
sudo bash <(curl -s https://raw.githubusercontent.com/bing0say/amazon-otp-private/main/txdoc-website/quick_deploy.sh)
```

### 3. 手动部署备选方案
```bash
cd /tmp
git clone https://github.com/bing0say/amazon-otp-private.git
cd amazon-otp-private/txdoc-website
chmod +x deploy.sh
sudo ./deploy.sh
```

## 验证部署

```bash
# 检查服务状态
curl -I http://localhost/txdoc/

# 查看网站内容
curl http://localhost/txdoc/ | grep "Amazon订单自动化助手"
```

---

**🎯 部署完成后，即可使用 https://milo.ogskippy.com/txdoc 申请腾讯文档API！**