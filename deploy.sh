#!/bin/bash

# Amazon订单助手官网部署脚本
# 用于Mac Mini部署

set -e

echo "🚀 开始部署 Amazon订单助手官网..."

# 配置变量
DOMAIN="milo.ogskippy.com"
SUBDIRECTORY="txdoc"

# 检测Homebrew路径（Apple Silicon vs Intel Mac）
if [[ -d "/opt/homebrew" ]]; then
    HOMEBREW_PREFIX="/opt/homebrew"
else
    HOMEBREW_PREFIX="/usr/local"
fi

WEB_ROOT="$HOMEBREW_PREFIX/var/www"
PROJECT_DIR="$WEB_ROOT/$SUBDIRECTORY"
NGINX_CONFIG="$HOMEBREW_PREFIX/etc/nginx/servers"
BACKUP_DIR="/tmp/website_backup_$(date +%Y%m%d_%H%M%S)"

# 检查用户权限（使用普通用户运行）
check_permissions() {
    echo "📋 检查部署权限..."
    if [ "$EUID" -eq 0 ]; then
        echo "⚠️  请不要使用 sudo 运行此脚本，Homebrew不支持root权限"
        exit 1
    fi
}

# 安装必要的软件
install_dependencies() {
    echo "📦 检查并安装依赖..."

    # 检查是否安装了 Homebrew
    if ! command -v brew &> /dev/null; then
        echo "Installing Homebrew..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi

    # 安装 nginx（如果未安装）
    if ! command -v nginx &> /dev/null; then
        echo "Installing nginx..."
        brew install nginx
    fi

    echo "✅ 依赖检查完成"
}

# 备份现有文件
backup_existing() {
    echo "💾 备份现有文件..."
    if [ -d "$PROJECT_DIR" ]; then
        cp -r "$PROJECT_DIR" "$BACKUP_DIR"
        echo "✅ 备份完成：$BACKUP_DIR"
    fi
}

# 创建项目目录
create_directories() {
    echo "📁 创建项目目录..."
    sudo mkdir -p "$PROJECT_DIR"
    sudo mkdir -p "$WEB_ROOT"
    sudo mkdir -p "$HOMEBREW_PREFIX/var/log/nginx"
    echo "✅ 目录创建完成"
}

# 复制网站文件
copy_files() {
    echo "📋 复制网站文件..."

    # 复制所有网站文件
    sudo cp -r ./* "$PROJECT_DIR/"

    # 设置正确的权限
    sudo chown -R $(whoami):staff "$PROJECT_DIR"
    sudo chmod -R 755 "$PROJECT_DIR"

    echo "✅ 文件复制完成"
}

# 配置Nginx
configure_nginx() {
    echo "⚙️  配置 Nginx..."

    # 确保nginx配置目录存在
    sudo mkdir -p "$NGINX_CONFIG"

    sudo tee "$NGINX_CONFIG/txdoc.conf" > /dev/null << EOF
server {
    listen 80;
    server_name $DOMAIN;

    # 主站点根目录
    root $WEB_ROOT;
    index index.html index.htm;

    # txdoc子目录配置
    location /$SUBDIRECTORY {
        alias $PROJECT_DIR;
        try_files \$uri \$uri/ /$SUBDIRECTORY/index.html;

        # 静态资源缓存
        location ~* \.(css|js|png|jpg|jpeg|gif|ico|svg)$ {
            expires 1y;
            add_header Cache-Control "public, immutable";
        }
    }

    # API回调处理
    location /$SUBDIRECTORY/callback {
        proxy_pass http://localhost:5002/callback;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }

    location /$SUBDIRECTORY/auth/callback {
        proxy_pass http://localhost:5002/auth/callback;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }

    # 安全设置
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header Referrer-Policy "no-referrer-when-downgrade" always;
    add_header Content-Security-Policy "default-src 'self' http: https: data: blob: 'unsafe-inline'" always;

    # 日志
    access_log $HOMEBREW_PREFIX/var/log/nginx/txdoc_access.log;
    error_log $HOMEBREW_PREFIX/var/log/nginx/txdoc_error.log;
}
EOF

    echo "✅ Nginx配置完成"
}

# 测试并重启Nginx
restart_nginx() {
    echo "🔄 重启 Nginx..."

    # 测试配置
    nginx -t
    if [ $? -ne 0 ]; then
        echo "❌ Nginx配置测试失败"
        exit 1
    fi

    # 重启nginx
    brew services restart nginx

    echo "✅ Nginx重启完成"
}

# 创建启动脚本
create_startup_script() {
    echo "📝 创建启动脚本..."

    cat > "$PROJECT_DIR/start_server.sh" << 'EOF'
#!/bin/bash

# Amazon订单助手服务启动脚本
echo "🚀 启动 Amazon订单助手服务..."

# 切换到项目目录
cd /path/to/amazon_otp

# 启动Web服务（端口5002）
if [ -f "optimized_main.py" ]; then
    python optimized_main.py &
    echo "✅ Web服务已启动在端口5002"
fi

# 启动nginx（如果未运行）
if ! pgrep -x "nginx" > /dev/null; then
    sudo nginx
    echo "✅ Nginx已启动"
fi

echo "🎉 所有服务已启动完成"
EOF

    chmod +x "$PROJECT_DIR/start_server.sh"
    echo "✅ 启动脚本创建完成"
}

# 生成SSL证书（Let's Encrypt）
setup_ssl() {
    echo "🔐 设置SSL证书..."

    if command -v certbot &> /dev/null; then
        # 如果有域名，可以申请SSL证书
        read -p "是否要申请SSL证书? (y/n): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            certbot --nginx -d $DOMAIN
            echo "✅ SSL证书设置完成"
        fi
    else
        echo "💡 建议安装certbot以获取SSL证书: brew install certbot"
    fi
}

# 运行部署
main() {
    echo "🎯 Amazon订单助手官网部署开始"
    echo "=================================="

    # 检查权限（确保不是root用户）
    check_permissions
    install_dependencies
    backup_existing
    create_directories
    copy_files
    configure_nginx
    restart_nginx
    create_startup_script

    echo ""
    echo "🎉 部署完成！"
    echo "=================================="
    echo "📍 网站地址: http://$DOMAIN/$SUBDIRECTORY"
    echo "📁 部署目录: $PROJECT_DIR"
    echo "⚙️  Nginx配置: $NGINX_CONFIG/txdoc.conf"
    echo "🔧 启动脚本: $PROJECT_DIR/start_server.sh"
    echo ""
    echo "📋 后续步骤："
    echo "1. 替换config.json中的域名配置"
    echo "2. 启动Amazon OTP服务（端口5002）"
    echo "3. 测试API回调功能"
    echo "4. 配置SSL证书（可选）"
    echo ""

    # 询问是否设置SSL
    setup_ssl
}

# 执行主函数
main "$@"