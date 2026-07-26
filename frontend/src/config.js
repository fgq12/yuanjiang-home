// 开发环境用代理，生产环境指向 Render 后端
// Vercel 部署时修改为你的 Render URL
export const API_BASE = import.meta.env.PROD
  ? 'https://your-app.onrender.com' // ← 部署时改成你的 Render 地址
  : ''
