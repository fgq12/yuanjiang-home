# Django + Vue 前后端分离项目

## Project
- **后端**: Django 6.0.7 + DRF 3.17.1，Python 3.14.6，SQLite
- **前端**: Vue 3 + Vite 8.1，独立项目在 `frontend/`
- **入口**: Django → `manage.py`（`config/wsgi.py`）；Vue → `frontend/src/main.js`
- **管理后台**: SimpleUI 2026.1.13，语言 zh-hans，超管 `kymlcode` / `admin123`

## Commands

| 操作 | 命令 |
|------|------|
| 激活虚拟环境 | `.\venv\Scripts\Activate.ps1` |
| Django 开发服务器 | `python manage.py runserver` → :8000 |
| 数据库迁移 | `python manage.py migrate` |
| 创建迁移 | `python manage.py makemigrations` |
| 创建超级用户 | `python manage.py createsuperuser` |
| Django shell | `python manage.py shell` |
| 前端开发服务器 | `cd frontend && npm run dev` → :5173 |
| 前端构建 | `cd frontend && npm run build` |
| 安装 Python 依赖 | `pip install <pkg> -i https://pypi.tuna.tsinghua.edu.cn/simple` |

## Architecture

```
django/
├── config/              # Django 项目配置包
│   ├── settings.py      # 集中配置（INSTALLED_APPS、数据库、i18n）
│   ├── urls.py          # 根路由（目前仅 admin/）
│   ├── wsgi.py / asgi.py
├── core/                # 主 Django 应用（models、views、admin）
│   ├── models.py        # 数据模型
│   ├── views.py         # 视图逻辑
│   ├── admin.py         # 管理后台注册
│   └── migrations/      # 数据库迁移文件
├── frontend/            # Vue 3 SPA（独立项目）
│   ├── src/
│   │   ├── App.vue      # 根组件
│   │   ├── main.js      # 入口
│   │   ├── components/  # 组件
│   │   └── assets/      # 静态资源
│   └── vite.config.js   # Vite 配置（含 /api → Django 代理）
├── venv/                # Python 虚拟环境（gitignore）
├── db.sqlite3           # SQLite 数据库
└── manage.py            # Django CLI 入口
```

**前后端分离**: Vue 开发服务器 (:5173) 通过 Vite proxy 将 `/api` 和 `/admin` 转发到 Django (:8000)，开发时无需跨域处理。

## Conventions
- **DRF API**: 在 `core/` 中编写 API 视图和序列化器，路由挂载到 `config/urls.py` 的 `/api/` 前缀
- **pip 镜像**: 安装包时使用清华源 `-i https://pypi.tuna.tsinghua.edu.cn/simple`
- **语言**: Django 默认语言为简体中文 (zh-hans)，时区 UTC
- **数据库**: 开发环境使用 SQLite，生产环境需切换
- **前端代理**: 修改 `frontend/vite.config.js` 的 `server.proxy` 来调整 API 转发规则

## Notes
-
