#!/bin/bash

# Amazon订单助手官网 - Mac Mini 快速部署脚本
# 一条命令完成全部部署

set -e

echo "🚀 Amazon订单助手官网 - 快速部署"
echo "=================================="
echo "目标域名: milo.ogskippy.com/txdoc"
echo "目标服务器: Mac Mini"
echo ""

# 检查是否在Mac Mini上运行
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ 此脚本仅适用于 macOS (Mac Mini)"
    exit 1
fi

# 检查是否有管理员权限
if [ "$EUID" -ne 0 ]; then
    echo "⚠️  需要管理员权限执行部署，将提示输入密码..."
    echo ""
fi

# 创建工作目录
WORK_DIR="/tmp/amazon-otp-website-deploy"
echo "📁 创建工作目录: $WORK_DIR"

# 清理可能存在的旧目录
if [ -d "$WORK_DIR" ]; then
    rm -rf "$WORK_DIR"
fi

# 克隆或更新项目
echo "📥 克隆项目代码..."
git clone https://github.com/bing0say/amazon-otp-private.git "$WORK_DIR"
cd "$WORK_DIR/txdoc-website"

# 检查必要文件
echo "🔍 检查项目文件..."
required_files=("index.html" "css/style.css" "js/main.js" "deploy.sh" "config.json")
for file in "${required_files[@]}"; do
    if [ ! -f "$file" ]; then
        echo "❌ 缺少必要文件: $file"
        exit 1
    fi
done
echo "✅ 项目文件检查完成"

# 执行部署脚本
echo ""
echo "🚀 开始执行部署..."
echo "=================================="
chmod +x deploy.sh
./deploy.sh

# 等待部署完成
sleep 2

# 执行部署验证
echo ""
echo "🧪 验证部署结果..."
echo "=================================="
chmod +x test_deployment.sh
./test_deployment.sh

# 清理工作目录
echo ""
echo "🧹 清理临时文件..."
cd /
rm -rf "$WORK_DIR"

echo ""
echo "🎉 快速部署完成！"
echo "=================================="
echo ""
echo "📍 访问您的网站:"
echo "   https://milo.ogskippy.com/txdoc"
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