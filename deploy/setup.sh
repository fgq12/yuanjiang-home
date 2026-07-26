#!/bin/bash
# 宝塔面板专用部署脚本
set -e

APP_DIR=/www/wwwroot/yuanjiang

echo "=== 1. 安装依赖 ==="
yum install -y python3 python3-pip git nodejs 2>/dev/null || apt install -y python3 python3-pip git nodejs

echo "=== 2. 克隆代码 ==="
mkdir -p $APP_DIR
cd $APP_DIR
git clone https://github.com/fgq12/yuanjiang-home.git .
chown -R www:www $APP_DIR

echo "=== 3. Python 虚拟环境 ==="
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
pip install mysqlclient

echo "=== 4. 构建前端 ==="
cd frontend
npm install
npm run build
cd ..

echo "=== 5. 配置环境变量 ==="
cat > .env <<EOF
SECRET_KEY=$(python3 -c "import secrets; print(secrets.token_urlsafe(50))")
DEBUG=False
ALLOWED_HOSTS=jyjj.online,www.jyjj.online
DATABASE_URL=mysql://yuanjiang:你的数据库密码@127.0.0.1:3306/yuanjiang
EOF

echo "=== 6. 执行迁移 ==="
source venv/bin/activate
python manage.py migrate
python manage.py collectstatic --noinput

echo "=== 7. 配置 Gunicorn ==="
cp deploy/gunicorn.service /etc/systemd/system/
systemctl daemon-reload
systemctl enable gunicorn
systemctl start gunicorn

echo "=== 完成！==="
echo "接下来去宝塔面板操作："
echo "1. 网站 → 添加站点 → 域名填 jyjj.online → 根目录选 $APP_DIR/frontend/dist"
echo "2. 站点设置 → 反向代理 → 添加 /api/ → http://127.0.0.1:8000"
echo "3. 站点设置 → 反向代理 → 添加 /admin/ → http://127.0.0.1:8000"
echo "4. 站点设置 → 反向代理 → 添加 /static/ → $APP_DIR/staticfiles"
