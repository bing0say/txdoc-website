#!/bin/bash

# Amazon订单助手官网 - 手动部署脚本
# 解决私有仓库和Homebrew权限问题

set -e

echo "🚀 Amazon订单助手官网 - 手动部署"
echo "=================================="
echo "目标域名: milo.ogskippy.com/txdoc"
echo "目标服务器: Mac Mini"
echo ""

# 检查是否在Mac Mini上运行
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ 此脚本仅适用于 macOS (Mac Mini)"
    exit 1
fi

# 检查当前目录是否包含必要文件
echo "🔍 检查项目文件..."
required_files=("index.html" "css/style.css" "js/main.js" "deploy.sh" "config.json")
for file in "${required_files[@]}"; do
    if [ ! -f "$file" ]; then
        echo "❌ 缺少必要文件: $file"
        echo "请确保在 txdoc-website 目录下运行此脚本"
        exit 1
    fi
done
echo "✅ 项目文件检查完成"

# 检查是否有git仓库访问权限
if [ ! -d ".git" ]; then
    echo "⚠️  当前目录不是git仓库，将跳过更新步骤"
else
    echo "📥 更新项目代码..."
    git pull origin main
fi

# 执行部署脚本
echo ""
echo "🚀 开始执行部署..."
echo "=================================="

# 确保deploy.sh有执行权限
chmod +x deploy.sh

# 运行部署脚本（不使用sudo，脚本内部会处理权限）
./deploy.sh

# 等待部署完成
sleep 2

# 执行部署验证
echo ""
echo "🧪 验证部署结果..."
echo "=================================="
if [ -f "test_deployment.sh" ]; then
    chmod +x test_deployment.sh
    ./test_deployment.sh
else
    echo "⚠️  未找到test_deployment.sh，进行基本验证..."

    # 基本验证
    echo "1. 检查网站文件..."
    if [ -f "/usr/local/var/www/txdoc/index.html" ]; then
        echo "✅ 网站文件存在"
    else
        echo "❌ 网站文件缺失"
    fi

    echo "2. 测试本地访问..."
    if curl -s http://localhost/txdoc/ > /dev/null 2>&1; then
        echo "✅ 本地HTTP访问正常"
    else
        echo "❌ 本地HTTP访问失败"
    fi
fi

echo ""
echo "🎉 手动部署完成！"
echo "=================================="
echo ""
echo "📍 访问您的网站:"
echo "   本地访问: http://localhost/txdoc/"
echo "   外网访问: https://milo.ogskippy.com/txdoc/"
echo ""
echo "📋 腾讯文档API申请信息:"
echo "   应用官网: https://milo.ogskippy.com/txdoc"
echo "   回调域名: https://milo.ogskippy.com/txdoc/callback"
echo ""
echo "💡 如需启动Amazon OTP服务，请运行:"
echo "   cd /path/to/amazon_otp"
echo "   source .venv/bin/activate"
echo "   python optimized_main.py"
echo ""
echo "🎯 现在可以开始申请腾讯文档API了！"