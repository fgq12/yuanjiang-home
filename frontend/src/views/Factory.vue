<template>
  <div class="page">
    <section class="page-hero">
      <div class="hero-bg" :style="{ backgroundImage: `url(${heroBg})` }"></div>
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <p class="section-label">OUR FACTORY</p>
        <h1>智能制造工厂</h1>
        <p class="subtitle">二十年沉淀，以实力铸就品质</p>
      </div>
    </section>

    <!-- 数据 -->
    <section class="section stats">
      <div class="section-inner">
        <div class="stats-grid">
          <div class="stat" v-for="s in stats" :key="s.label">
            <span class="stat-value">{{ s.value }}</span>
            <span class="stat-label">{{ s.label }}</span>
          </div>
        </div>
      </div>
    </section>

    <!-- 实景 -->
    <section class="section gallery">
      <div class="section-inner">
        <p class="section-label center">FACTORY TOUR</p>
        <h2 class="section-title">工厂实景</h2>
        <div class="gallery-grid">
          <div class="gallery-item" v-for="(img, i) in galleryImages" :key="i">
            <div class="gallery-img" :style="{ backgroundImage: `url(${img})` }"></div>
            <p>{{ scenes[i] }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 设备 -->
    <section class="section equipment">
      <div class="section-inner">
        <p class="section-label center">PRODUCTION LINE</p>
        <h2 class="section-title">先进生产线</h2>
        <div class="eq-grid">
          <div class="eq-item" v-for="eq in equipment" :key="eq.name">
            <h3>{{ eq.name }}</h3>
            <p>{{ eq.desc }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 认证 -->
    <section class="section cert">
      <div class="section-inner">
        <p class="section-label center">CERTIFICATIONS</p>
        <h2 class="section-title">国际认证</h2>
        <div class="cert-grid">
          <div class="cert-card" v-for="c in certs" :key="c.name">
            <span class="cert-icon">✓</span>
            <div>
              <h3>{{ c.name }}</h3>
              <p>{{ c.desc }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 客户 -->
    <section class="section clients">
      <div class="section-inner">
        <p class="section-label center">TRUSTED BY</p>
        <h2 class="section-title">服务客户</h2>
        <div class="clients-grid">
          <div class="client-item" v-for="c in clients" :key="c">{{ c }}</div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
const heroBg = 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=1920&q=80'
const galleryImages = [
  'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=800&q=80',
  'https://images.unsplash.com/photo-1504917595217-d4dc5ebe6122?w=800&q=80',
  'https://images.unsplash.com/photo-1513828583688-c52646db42da?w=800&q=80',
  'https://images.unsplash.com/photo-1531973576160-7125cd663d86?w=800&q=80',
]
const stats = [
  { value: '20+', label: '年制造经验' },
  { value: '50,000㎡', label: '生产基地' },
  { value: '300+', label: '技术工匠' },
  { value: '50+', label: '出口国家' },
]
const scenes = ['智能化板材切割中心', 'CNC 精密加工车间', '自动化喷涂生产线', '成品品控检验区']
const equipment = [
  { name: '德国豪迈生产线', desc: '引进德国 HOMAG 全自动电子开料锯与封边机，精度控制在 0.1mm 以内。' },
  { name: '意大利五轴 CNC', desc: '意大利 BIESSE 五轴加工中心，实现复杂曲面的一次成型。' },
  { name: '全自动喷涂车间', desc: '日本安川机器人喷涂系统，确保漆面均匀细腻，环保无污染。' },
]
const certs = [
  { name: 'ISO 9001', desc: '国际质量管理体系认证，确保每个环节标准化运作。' },
  { name: 'ISO 14001', desc: '环境管理体系认证，绿色生产，可持续发展。' },
  { name: 'FSC 认证', desc: '森林管理委员会认证，所有木材来源可追溯、可持续。' },
  { name: 'CARB P2', desc: '美国加州空气资源委员会认证，甲醛释放量全球最严格标准。' },
  { name: 'CE 认证', desc: '符合欧盟安全、健康和环保要求，畅销欧洲市场。' },
]
const clients = ['万达集团', '万科地产', '希尔顿酒店', '洲际酒店', '碧桂园', '融创中国', '保利发展']
</script>

<style scoped>
.page-hero {
  padding: 180px 60px 120px;
  text-align: center;
  position: relative;
  overflow: hidden;
}
.hero-bg { position: absolute; inset: 0; background-size: cover; background-position: center; filter: brightness(0.35); }
.hero-overlay { position: absolute; inset: 0; background: radial-gradient(ellipse at center, transparent 30%, rgba(0,0,0,0.5) 100%); }
.hero-content { position: relative; z-index: 1; }
.section-label { font-size: 12px; letter-spacing: 5px; color: #c9a96e; margin-bottom: 20px; font-weight: 400; }
.section-label.center { text-align: center; }
.page-hero h1 { font-size: 42px; font-weight: 200; color: #fff; letter-spacing: 10px; margin-bottom: 16px; }
.subtitle { color: rgba(255,255,255,0.4); font-size: 14px; font-weight: 300; letter-spacing: 4px; }

.section { padding: 110px 0; }
.section-inner { max-width: 1200px; margin: 0 auto; padding: 0 60px; }
.section-title { font-size: 34px; font-weight: 200; color: #fff; letter-spacing: 6px; text-align: center; margin-bottom: 60px; }

/* Stats */
.stats { background: #080808; border-bottom: 1px solid rgba(255,255,255,0.03); }
.stats-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 2px; }
.stat { text-align: center; padding: 64px 24px; background: #0d0d0d; }
.stat-value { display: block; font-size: 48px; font-weight: 100; color: #c9a96e; font-family: 'Georgia', serif; margin-bottom: 12px; }
.stat-label { font-size: 13px; color: rgba(255,255,255,0.4); letter-spacing: 3px; font-weight: 300; }

/* Gallery */
.gallery { background: #0a0a0a; }
.gallery-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 32px; }
.gallery-item p { text-align: center; margin-top: 18px; font-size: 13px; color: rgba(255,255,255,0.4); letter-spacing: 3px; font-weight: 300; }
.gallery-img { width: 100%; aspect-ratio: 16/9; background-size: cover; background-position: center; border: 1px solid rgba(255,255,255,0.06); filter: brightness(0.8); transition: filter 0.3s; }
.gallery-item:hover .gallery-img { filter: brightness(1); }

/* Equipment */
.equipment { background: #080808; border-top: 1px solid rgba(255,255,255,0.03); }
.eq-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 36px; }
.eq-item { padding: 44px 28px; background: #0d0d0d; border: 1px solid rgba(255,255,255,0.04); transition: border-color 0.3s; }
.eq-item:hover { border-color: rgba(201,169,110,0.2); }
.eq-item h3 { font-size: 17px; font-weight: 300; color: #fff; letter-spacing: 2px; margin-bottom: 14px; }
.eq-item p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.8; font-weight: 300; }

/* Cert */
.cert { background: #0a0a0a; }
.cert-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; }
.cert-card { display: flex; gap: 18px; align-items: flex-start; padding: 32px 28px; background: #0d0d0d; border: 1px solid rgba(255,255,255,0.04); transition: border-color 0.3s; }
.cert-card:hover { border-color: rgba(201,169,110,0.2); }
.cert-icon { font-size: 20px; color: #c9a96e; flex-shrink: 0; margin-top: 2px; }
.cert-card h3 { font-size: 15px; font-weight: 300; color: #fff; letter-spacing: 2px; margin-bottom: 6px; }
.cert-card p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.7; font-weight: 300; }

/* Clients */
.clients { background: #080808; border-top: 1px solid rgba(255,255,255,0.03); }
.clients-grid { display: flex; justify-content: center; flex-wrap: wrap; gap: 32px; }
.client-item { font-size: 14px; color: rgba(255,255,255,0.3); letter-spacing: 3px; font-weight: 300; padding: 12px 24px; border: 1px solid rgba(255,255,255,0.04); transition: color 0.3s, border-color 0.3s; }
.client-item:hover { color: rgba(201,169,110,0.6); border-color: rgba(201,169,110,0.25); }

@media (max-width: 768px) {
  .stats-grid { grid-template-columns: repeat(2, 1fr); }
  .gallery-grid { grid-template-columns: 1fr; }
  .eq-grid, .cert-grid { grid-template-columns: 1fr; }
  .clients-grid { gap: 16px; }
  .section-inner { padding: 0 24px; }
}
</style>
