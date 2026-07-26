<template>
  <div class="page">
    <!-- Hero -->
    <section class="hero">
      <div class="hero-bg" :style="{ backgroundImage: `url(${images.hero})` }"></div>
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <p class="hero-tag">— 源头工厂 · 直供全球 —</p>
        <h1 class="hero-title">以匠人之心<br/>定义家居美学</h1>
        <p class="hero-desc">从原材料到成品，省去所有中间环节，为您呈现真正的工厂直供品质。</p>
      </div>
      <div class="hero-scroll"><span class="scroll-line"></span></div>
    </section>

    <!-- 品牌理念 -->
    <section class="section intro">
      <div class="section-inner">
        <div class="intro-grid">
          <div class="intro-text">
            <p class="section-label">BRAND PHILOSOPHY</p>
            <h2>源于工厂<br/>归于生活</h2>
            <p class="intro-body">
              我们深耕家居制造领域二十年，拥有完整的生产线与供应链体系。
              每一件作品，从选材到成型，都在自有工厂内严格把控，确保品质与价格的绝对优势。
              不做中间商，只做源头供应商。
            </p>
            <router-link to="/factory" class="btn-outline">了解工厂</router-link>
          </div>
          <div class="intro-image">
            <img :src="images.intro" alt="工厂实景" class="intro-img" />
          </div>
        </div>
      </div>
    </section>

    <!-- 核心优势 -->
    <section class="section advantages">
      <div class="section-inner">
        <p class="section-label center">CORE ADVANTAGES</p>
        <h2 class="section-title">选择我们的理由</h2>
        <div class="adv-grid">
          <div class="adv-card" v-for="item in advantages" :key="item.title">
            <div class="adv-icon">{{ item.icon }}</div>
            <h3>{{ item.title }}</h3>
            <p>{{ item.desc }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 数据展示 -->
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

    <!-- 精选产品 -->
    <section class="section featured">
      <div class="section-inner">
        <p class="section-label center">FEATURED COLLECTION</p>
        <h2 class="section-title">精选产品系列</h2>
        <div class="featured-grid">
          <div class="featured-card" v-for="(item, index) in featured" :key="item.title">
            <div class="featured-img" :style="{ backgroundImage: `url(${images.featured[index]})` }"></div>
            <div class="featured-info">
              <h3>{{ item.title }}</h3>
              <p>{{ item.desc }}</p>
            </div>
          </div>
        </div>
        <div class="center-btn">
          <router-link to="/products" class="btn-outline">查看全部产品</router-link>
        </div>
      </div>
    </section>

    <!-- 服务承诺 -->
    <section class="section promise">
      <div class="section-inner">
        <p class="section-label center">OUR PROMISE</p>
        <h2 class="section-title">品质服务承诺</h2>
        <div class="promise-grid">
          <div class="promise-card" v-for="p in promises" :key="p.title">
            <div class="promise-num">{{ p.num }}</div>
            <h3>{{ p.title }}</h3>
            <p>{{ p.desc }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- CTA -->
    <section class="section cta">
      <div class="section-inner">
        <div class="cta-box">
          <h2>开启您的专属定制之旅</h2>
          <p>无论您是个人客户还是商业伙伴，我们都将为您提供最具竞争力的工厂直供方案。</p>
          <div class="cta-actions">
            <router-link to="/custom" class="btn-gold">定制咨询</router-link>
            <router-link to="/contact" class="btn-border">联系我们</router-link>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
const images = {
  hero: 'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?w=1920&q=80',
  intro: 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=800&q=80',
  featured: [
    'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=600&q=80',
    'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?w=600&q=80',
    'https://images.unsplash.com/photo-1600585154526-990dced4db0d?w=600&q=80',
  ],
}
const stats = [
  { value: '20+', label: '年制造经验' },
  { value: '50,000㎡', label: '生产基地' },
  { value: '300+', label: '技术工匠' },
  { value: '50+', label: '出口国家' },
]
const advantages = [
  { icon: '◆', title: '源头直供', desc: '自有工厂生产，去除中间环节，价格透明，品质可控。' },
  { icon: '◇', title: '精工定制', desc: '支持全屋定制，一对一设计服务，满足您的个性化需求。' },
  { icon: '◆', title: '品质保障', desc: '严选进口原材料，通过国际质量体系认证，耐用环保。' },
]
const featured = [
  { title: '极简系列', desc: '以简约线条勾勒现代生活美学' },
  { title: '轻奢系列', desc: '低调中彰显不凡品味' },
  { title: '新中式系列', desc: '东方韵味与现代设计的融合' },
]
const promises = [
  { num: '01', title: '免费设计', desc: '资深设计师一对一服务，方案不满意不收费。' },
  { num: '02', title: '工厂直发', desc: '所有产品从工厂直达，省去经销商加价环节。' },
  { num: '03', title: '五年质保', desc: '核心部件享受五年超长质保，终身维护。' },
  { num: '04', title: '终身服务', desc: '安装完成后定期回访，提供终身专业维护支持。' },
]
</script>

<style scoped>
/* Hero */
.hero {
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
  overflow: hidden;
}
.hero-bg {
  position: absolute;
  inset: 0;
  background-size: cover;
  background-position: center;
  filter: brightness(0.3);
}
.hero-overlay {
  position: absolute;
  inset: 0;
  background: radial-gradient(ellipse at center, transparent 20%, rgba(0,0,0,0.6) 100%);
}
.hero-content { position: relative; text-align: center; z-index: 1; }
.hero-tag { color: #c9a96e; font-size: 13px; letter-spacing: 6px; margin-bottom: 32px; font-weight: 300; }
.hero-title { font-size: 64px; font-weight: 200; line-height: 1.3; color: #fff; letter-spacing: 8px; margin-bottom: 28px; }
.hero-desc { color: rgba(255,255,255,0.45); font-size: 15px; font-weight: 300; letter-spacing: 3px; max-width: 480px; margin: 0 auto; }
.hero-scroll { position: absolute; bottom: 48px; left: 50%; transform: translateX(-50%); z-index: 1; }
.scroll-line { display: block; width: 1px; height: 48px; background: linear-gradient(to bottom, rgba(201,169,110,0.6), transparent); }

/* Sections */
.section { padding: 120px 0; }
.section-inner { max-width: 1200px; margin: 0 auto; padding: 0 60px; }
.section-label { font-size: 12px; letter-spacing: 5px; color: #c9a96e; margin-bottom: 20px; font-weight: 400; }
.section-label.center { text-align: center; }
.section-title { font-size: 36px; font-weight: 200; color: #fff; letter-spacing: 6px; text-align: center; margin-bottom: 64px; }

/* Intro */
.intro { background: #080808; }
.intro-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 80px; align-items: center; }
.intro-text h2 { font-size: 32px; font-weight: 200; color: #fff; letter-spacing: 4px; line-height: 1.5; margin-bottom: 28px; }
.intro-body { color: rgba(255,255,255,0.45); font-size: 15px; line-height: 2; font-weight: 300; margin-bottom: 36px; }
.intro-image { position: relative; overflow: hidden; }
.intro-img { width: 100%; aspect-ratio: 4/3; object-fit: cover; border: 1px solid rgba(201,169,110,0.12); filter: brightness(0.85); }

/* Advantages */
.advantages { background: #0a0a0a; }
.adv-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 48px; }
.adv-card { text-align: center; padding: 48px 32px; border: 1px solid rgba(255,255,255,0.04); transition: border-color 0.3s; }
.adv-card:hover { border-color: rgba(201,169,110,0.25); }
.adv-icon { font-size: 28px; color: #c9a96e; margin-bottom: 24px; }
.adv-card h3 { font-size: 18px; font-weight: 300; color: #fff; letter-spacing: 3px; margin-bottom: 14px; }
.adv-card p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.8; font-weight: 300; }

/* Stats */
.stats { background: #080808; border-top: 1px solid rgba(255,255,255,0.03); border-bottom: 1px solid rgba(255,255,255,0.03); }
.stats-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 2px; }
.stat { text-align: center; padding: 64px 24px; background: #0d0d0d; }
.stat-value { display: block; font-size: 48px; font-weight: 100; color: #c9a96e; font-family: 'Georgia', serif; margin-bottom: 12px; }
.stat-label { font-size: 13px; color: rgba(255,255,255,0.4); letter-spacing: 3px; font-weight: 300; }

/* Featured */
.featured { background: #0a0a0a; }
.featured-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 32px; margin-bottom: 60px; }
.featured-card { border: 1px solid rgba(255,255,255,0.04); transition: border-color 0.3s; overflow: hidden; }
.featured-card:hover { border-color: rgba(201,169,110,0.2); }
.featured-img { width: 100%; aspect-ratio: 3/4; background-size: cover; background-position: center; filter: brightness(0.75); transition: transform 0.5s, filter 0.5s; }
.featured-card:hover .featured-img { transform: scale(1.04); filter: brightness(1); }
.featured-info { padding: 24px; }
.featured-info h3 { font-size: 16px; font-weight: 300; color: #fff; letter-spacing: 3px; margin-bottom: 8px; }
.featured-info p { font-size: 13px; color: rgba(255,255,255,0.4); font-weight: 300; }
.center-btn { text-align: center; }

/* Promise */
.promise { background: #080808; }
.promise-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 24px; }
.promise-card { text-align: center; padding: 48px 20px; background: #0d0d0d; border: 1px solid rgba(255,255,255,0.03); transition: border-color 0.3s; }
.promise-card:hover { border-color: rgba(201,169,110,0.2); }
.promise-num { font-size: 36px; font-weight: 100; color: rgba(201,169,110,0.4); font-family: 'Georgia', serif; margin-bottom: 16px; }
.promise-card h3 { font-size: 16px; font-weight: 300; color: #fff; letter-spacing: 3px; margin-bottom: 10px; }
.promise-card p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.7; font-weight: 300; }

/* CTA */
.cta { background: #0a0a0a; }
.cta-box { text-align: center; padding: 80px 60px; background: #0d0d0d; border: 1px solid rgba(201,169,110,0.15); }
.cta-box h2 { font-size: 30px; font-weight: 200; color: #fff; letter-spacing: 6px; margin-bottom: 20px; }
.cta-box p { font-size: 14px; color: rgba(255,255,255,0.35); letter-spacing: 2px; margin-bottom: 40px; font-weight: 300; }
.cta-actions { display: flex; gap: 24px; justify-content: center; }
.btn-gold { display: inline-block; padding: 15px 48px; background: #c9a96e; color: #080808; text-decoration: none; font-size: 13px; letter-spacing: 4px; font-weight: 400; transition: background 0.3s; }
.btn-gold:hover { background: #d4b87a; }
.btn-outline, .btn-border { display: inline-block; padding: 14px 48px; border: 1px solid rgba(201,169,110,0.4); color: #c9a96e; text-decoration: none; font-size: 13px; letter-spacing: 4px; font-weight: 300; transition: background 0.3s, color 0.3s; }
.btn-outline:hover, .btn-border:hover { background: #c9a96e; color: #080808; }

@media (max-width: 768px) {
  .hero-title { font-size: 36px; letter-spacing: 4px; }
  .intro-grid { grid-template-columns: 1fr; gap: 40px; }
  .adv-grid, .promise-grid { grid-template-columns: 1fr 1fr; gap: 16px; }
  .stats-grid { grid-template-columns: repeat(2, 1fr); }
  .featured-grid { grid-template-columns: 1fr; }
  .cta-actions { flex-direction: column; align-items: center; }
  .cta-box { padding: 60px 24px; }
  .section { padding: 80px 0; }
  .section-inner { padding: 0 24px; }
}
</style>
