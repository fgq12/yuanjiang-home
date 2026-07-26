#!/bin/bash
# 服务器一键部署脚本，在 Ubuntu 22.04 上以 root 执行
set -e

echo "=== 1. 更新系统 ==="
apt update && apt upgrade -y

echo "=== 2. 安装基础依赖 ==="
apt install -y python3 python3-venv python3-pip nginx mysql-server git nodejs npm

echo "=== 3. 安装 Node 16+ (Vue 构建用) ==="
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs

echo "=== 4. 创建项目目录 ==="
mkdir -p /var/www/yuanjiang
cd /var/www/yuanjiang

echo "=== 5. 克隆代码 ==="
git clone https://github.com/fgq12/yuanjiang-home.git .
chown -R $USER:$USER /var/www/yuanjiang

echo "=== 6. 创建 Python 虚拟环境 ==="
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
pip install mysqlclient

echo "=== 7. 构建 Vue 前端 ==="
cd frontend
npm install
npm run build
cd ..

echo "=== 8. 配置 MySQL 数据库 ==="
mysql -u root <<SQL
CREATE DATABASE IF NOT EXISTS yuanjiang CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'yuanjiang'@'localhost' IDENTIFIED BY 'YuanJiang@2026!';
GRANT ALL PRIVILEGES ON yuanjiang.* TO 'yuanjiang'@'localhost';
FLUSH PRIVILEGES;
SQL

echo "=== 9. 创建 .env 配置文件 ==="
cat > .env <<EOF
SECRET_KEY=$(python3 -c "import secrets; print(secrets.token_urlsafe(50))")
DEBUG=False
ALLOWED_HOSTS=jyjj.online,www.jyjj.online,你的服务器IP
DATABASE_URL=mysql://yuanjiang:YuanJiang@2026!@127.0.0.1:3306/yuanjiang
EOF

echo "=== 10. 执行数据库迁移 ==="
source venv/bin/activate
python manage.py migrate
python manage.py collectstatic --noinput

echo "=== 11. 配置 Nginx ==="
cp deploy/nginx.conf /etc/nginx/sites-available/yuanjiang
ln -sf /etc/nginx/sites-available/yuanjiang /etc/nginx/sites-enabled/
nginx -t && systemctl restart nginx

echo "=== 12. 配置 Gunicorn 服务 ==="
cp deploy/gunicorn.service /etc/systemd/system/
systemctl daemon-reload
systemctl enable gunicorn
systemctl start gunicorn

echo "=== 部署完成！==="
echo "请确保："
echo "1. 域名已解析到本服务器 IP"
echo "2. 修改 /var/www/yuanjiang/.env 中的域名"
echo "3. 运行: certbot --nginx -d 你的域名.com 安装 HTTPS"
