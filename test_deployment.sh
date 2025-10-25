#!/bin/bash

# Amazon订单助手官网部署验证脚本

echo "🧪 开始验证部署状态..."
echo "=================================="

# 检测Homebrew路径（Apple Silicon vs Intel Mac）
if [[ -d "/opt/homebrew" ]]; then
    HOMEBREW_PREFIX="/opt/homebrew"
else
    HOMEBREW_PREFIX="/usr/local"
fi

WEB_ROOT="$HOMEBREW_PREFIX/var/www"

# 颜色定义
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查函数
check_status() {
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ $1${NC}"
        return 0
    else
        echo -e "${RED}❌ $1${NC}"
        return 1
    fi
}

# 1. 检查Nginx是否运行
echo "1. 检查Nginx服务状态..."
pgrep nginx > /dev/null 2>&1
check_status "Nginx服务运行状态"

# 2. 检查端口监听
echo "2. 检查端口监听..."
lsof -i :80 > /dev/null 2>&1
check_status "端口80监听状态"

# 3. 检查网站文件
echo "3. 检查网站文件..."
if [ -f "$WEB_ROOT/txdoc/index.html" ]; then
    check_status "网站文件存在"
else
    check_status "网站文件缺失"
fi

# 4. 检查Nginx配置
echo "4. 检查Nginx配置..."
nginx -t > /dev/null 2>&1
check_status "Nginx配置语法"

# 5. 测试本地访问
echo "5. 测试本地HTTP访问..."
curl -s http://localhost/txdoc/ > /dev/null 2>&1
check_status "本地HTTP访问"

# 6. 测试网站内容
echo "6. 验证网站内容..."
CONTENT=$(curl -s http://localhost/txdoc/ | grep "Amazon订单自动化助手")
if [ ! -z "$CONTENT" ]; then
    check_status "网站内容验证"
else
    check_status "网站内容验证失败"
fi

# 7. 检查SSL证书（如果存在）
echo "7. 检查SSL证书..."
if [ -f "/etc/letsencrypt/live/milo.ogskippy.com/fullchain.pem" ]; then
    check_status "SSL证书已安装"

    # 测试HTTPS访问
    curl -s https://milo.ogskippy.com/txdoc/ > /dev/null 2>&1
    check_status "HTTPS访问测试"
else
    echo -e "${YELLOW}ℹ️  SSL证书未安装（可选）${NC}"
fi

# 8. 检查日志文件
echo "8. 检查日志文件..."
if [ -f "$HOMEBREW_PREFIX/var/log/nginx/txdoc_access.log" ]; then
    check_status "访问日志文件"
else
    check_status "访问日志文件缺失"
fi

# 9. 检查Amazon OTP服务连接
echo "9. 检查Amazon OTP服务连接..."
curl -s http://localhost:5002/health > /dev/null 2>&1
if [ $? -eq 0 ]; then
    check_status "Amazon OTP服务连接"
else
    echo -e "${YELLOW}⚠️  Amazon OTP服务未运行（需要手动启动）${NC}"
fi

echo ""
echo "=================================="
echo "🎯 部署验证完成！"
echo ""

# 显示访问链接
echo -e "${GREEN}📍 访问链接:${NC}"
echo "   本地访问: http://localhost/txdoc/"
echo "   外网访问: https://milo.ogskippy.com/txdoc/"
echo ""

# 显示腾讯文档API申请信息
echo -e "${GREEN}📋 腾讯文档API申请信息:${NC}"
echo "   应用官网: https://milo.ogskippy.com/txdoc"
echo "   回调域名: https://milo.ogskippy.com/txdoc/callback"
echo "   应用名称: Amazon订单自动化助手"
echo ""

# 检查是否需要启动Amazon OTP服务
if ! curl -s http://localhost:5002/health > /dev/null 2>&1; then
    echo -e "${YELLOW}💡 下一步操作:${NC}"
    echo "   1. 启动Amazon OTP主服务:"
    echo "      cd /path/to/amazon_otp"
    echo "      source .venv/bin/activate"
    echo "      python optimized_main.py"
    echo ""
fi

echo -e "${GREEN}🎉 您的官网已准备就绪，可以开始申请腾讯文档API了！${NC}"