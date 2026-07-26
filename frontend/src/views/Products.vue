<template>
  <div class="page">
    <section class="page-hero">
      <div class="hero-bg" :style="{ backgroundImage: `url(${heroBg})` }"></div>
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <p class="section-label">OUR COLLECTION</p>
        <h1>全系列产品</h1>
        <p class="subtitle">每一件作品，皆源自工厂的匠心打磨</p>
      </div>
    </section>

    <!-- 分类 -->
    <section class="section categories">
      <div class="section-inner">
        <div class="cat-grid">
          <div class="cat-card" v-for="cat in categories" :key="cat.title">
            <div class="cat-img" :style="{ backgroundImage: `url(${cat.img})` }"></div>
            <div class="cat-info">
              <span class="cat-tag">{{ cat.tag }}</span>
              <h3>{{ cat.title }}</h3>
              <p>{{ cat.desc }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 材质 -->
    <section class="section materials">
      <div class="section-inner">
        <p class="section-label center">PREMIUM MATERIALS</p>
        <h2 class="section-title">严选材质</h2>
        <div class="mat-grid">
          <div class="mat-card" v-for="m in materials" :key="m.name">
            <h3>{{ m.name }}</h3>
            <p>{{ m.desc }}</p>
          </div>
        </div>
      </div>
    </section>

    <!-- 工艺 -->
    <section class="section process">
      <div class="section-inner">
        <p class="section-label center">QUALITY ASSURANCE</p>
        <h2 class="section-title">从原料到成品</h2>
        <div class="process-steps">
          <div class="step" v-for="(step, i) in steps" :key="i">
            <span class="step-num">{{ String(i + 1).padStart(2, '0') }}</span>
            <h4>{{ step }}</h4>
          </div>
        </div>
      </div>
    </section>

    <!-- 案例 -->
    <section class="section cases">
      <div class="section-inner">
        <p class="section-label center">SUCCESS CASES</p>
        <h2 class="section-title">合作案例</h2>
        <div class="cases-grid">
          <div class="case-card" v-for="c in cases" :key="c.name">
            <div class="case-head">
              <span class="case-tag">{{ c.type }}</span>
              <span class="case-city">{{ c.city }}</span>
            </div>
            <h3>{{ c.name }}</h3>
            <p>{{ c.desc }}</p>
            <div class="case-stat">
              <span>{{ c.scale }}</span>
              <span class="case-divider">|</span>
              <span>{{ c.period }}</span>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
const heroBg = 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=1920&q=80'
const categories = [
  { tag: '沙发', title: '沙发系列', desc: '意大利进口头层牛皮，手工拉扣工艺，极简与舒适的完美平衡', img: 'https://images.pexels.com/photos/1866149/pexels-photo-1866149.jpeg?w=600&q=80' },
  { tag: '床具', title: '床具系列', desc: '实木框架结构，高密度回弹海绵，给您云端般的睡眠体验', img: 'https://images.pexels.com/photos/276534/pexels-photo-276534.jpeg?w=600&q=80' },
  { tag: '餐桌', title: '餐桌系列', desc: '天然大理石台面搭配不锈钢底座，奢华中不失实用', img: 'https://images.pexels.com/photos/1080696/pexels-photo-1080696.jpeg?w=600&q=80' },
  { tag: '书柜', title: '书柜系列', desc: '北美黑胡桃木打造，纹理自然流畅，承载您的精神世界', img: 'https://pic.rmb.bdstatic.com/bjh/news/8955c17e903946fcc2830f067f022b09.png' },
  { tag: '柜体', title: '柜体系列', desc: 'E0 级环保板材，个性化定制尺寸，满足不同空间需求', img: 'https://images.pexels.com/photos/245208/pexels-photo-245208.jpeg?w=600&q=80' },
  { tag: '软装', title: '软装饰品', desc: '精选全球面料与辅料，为空间增添最后一抹温度', img: 'https://images.pexels.com/photos/271805/pexels-photo-271805.jpeg?w=600&q=80' },
]
const materials = [
  { name: '北美黑胡桃', desc: '纹理细腻流畅，色泽深沉稳重，百年成材的珍稀木种。' },
  { name: '意大利岩板', desc: '耐高温、抗刮磨，零渗透，还原天然石材的极致美感。' },
  { name: '进口头层牛皮', desc: '意大利传统鞣制工艺，触感柔软，历久弥新。' },
  { name: '德国五金系统', desc: '百隆 Blum + 海蒂诗 Hettich，静音缓冲，30万次开合测试。' },
]
const steps = ['精选原料', '精密加工', '手工打磨', '质检包装', '物流配送']
const cases = [
  { type: '酒店工程', city: '上海', name: '外滩华尔道夫酒店', desc: '提供全案定制家具解决方案，涵盖客房、大堂、餐厅等区域。', scale: '320间客房', period: '6个月' },
  { type: '样板房', city: '深圳', name: '深圳湾壹号', desc: '为高端住宅项目提供精装样板房全套家具定制服务。', scale: '120套', period: '3个月' },
  { type: '全屋定制', city: '北京', name: '西山私人别墅', desc: '2000㎡独栋别墅全屋定制，极简轻奢风格一站式落地。', scale: '2000㎡', period: '8个月' },
]
</script>

<style scoped>
.page-hero {
  padding: 180px 60px 120px;
  text-align: center;
  position: relative;
  overflow: hidden;
}
.hero-bg {
  position: absolute;
  inset: 0;
  background-size: cover;
  background-position: center;
  filter: brightness(0.35);
}
.hero-overlay {
  position: absolute;
  inset: 0;
  background: radial-gradient(ellipse at center, transparent 30%, rgba(0,0,0,0.5) 100%);
}
.hero-content { position: relative; z-index: 1; }
.section-label { font-size: 12px; letter-spacing: 5px; color: #c9a96e; margin-bottom: 20px; font-weight: 400; }
.section-label.center { text-align: center; }
.page-hero h1 { font-size: 42px; font-weight: 200; color: #fff; letter-spacing: 10px; margin-bottom: 16px; }
.subtitle { color: rgba(255,255,255,0.4); font-size: 14px; font-weight: 300; letter-spacing: 4px; }

.section { padding: 110px 0; }
.section-inner { max-width: 1200px; margin: 0 auto; padding: 0 60px; }
.section-title { font-size: 34px; font-weight: 200; color: #fff; letter-spacing: 6px; text-align: center; margin-bottom: 60px; }

/* Categories */
.categories { background: #0a0a0a; }
.cat-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 32px; }
.cat-card { border: 1px solid rgba(255,255,255,0.04); transition: border-color 0.3s; overflow: hidden; background: #0d0d0d; }
.cat-card:hover { border-color: rgba(201,169,110,0.2); }
.cat-img { width: 100%; aspect-ratio: 4/3; background-size: cover; background-position: center; filter: brightness(0.75); transition: transform 0.5s, filter 0.5s; }
.cat-card:hover .cat-img { transform: scale(1.04); filter: brightness(1); }
.cat-info { padding: 28px 24px; }
.cat-tag { display: inline-block; font-size: 11px; color: #c9a96e; letter-spacing: 3px; margin-bottom: 10px; padding-bottom: 8px; border-bottom: 1px solid rgba(201,169,110,0.2); }
.cat-info h3 { font-size: 18px; font-weight: 300; color: #fff; letter-spacing: 3px; margin-bottom: 8px; }
.cat-info p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.8; font-weight: 300; }

/* Materials */
.materials { background: #080808; border-top: 1px solid rgba(255,255,255,0.03); border-bottom: 1px solid rgba(255,255,255,0.03); }
.mat-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 24px; }
.mat-card { text-align: center; padding: 52px 24px; background: #0d0d0d; border: 1px solid rgba(255,255,255,0.04); transition: border-color 0.3s; }
.mat-card:hover { border-color: rgba(201,169,110,0.2); }
.mat-card h3 { font-size: 17px; font-weight: 300; color: #c9a96e; letter-spacing: 3px; margin-bottom: 14px; }
.mat-card p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.9; font-weight: 300; }

/* Process */
.process { background: #0a0a0a; }
.process-steps { display: flex; justify-content: space-between; align-items: flex-start; gap: 24px; }
.step { text-align: center; flex: 1; }
.step-num { display: block; font-size: 48px; font-weight: 100; color: #c9a96e; font-family: 'Georgia', serif; margin-bottom: 16px; }
.step h4 { font-size: 14px; font-weight: 300; color: rgba(255,255,255,0.5); letter-spacing: 3px; }

/* Cases */
.cases { background: #080808; }
.cases-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 28px; }
.case-card { background: #0d0d0d; padding: 36px 28px; border: 1px solid rgba(255,255,255,0.04); transition: border-color 0.3s; }
.case-card:hover { border-color: rgba(201,169,110,0.2); }
.case-head { display: flex; justify-content: space-between; margin-bottom: 16px; }
.case-tag { font-size: 11px; color: #c9a96e; letter-spacing: 2px; padding: 3px 10px; border: 1px solid rgba(201,169,110,0.2); }
.case-city { font-size: 12px; color: rgba(255,255,255,0.35); }
.case-card h3 { font-size: 18px; font-weight: 300; color: #fff; letter-spacing: 2px; margin-bottom: 12px; }
.case-card p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.7; font-weight: 300; margin-bottom: 20px; }
.case-stat { font-size: 12px; color: rgba(255,255,255,0.3); font-weight: 300; letter-spacing: 1px; }
.case-divider { margin: 0 8px; color: rgba(255,255,255,0.15); }

@media (max-width: 768px) {
  .cat-grid, .cases-grid { grid-template-columns: 1fr; }
  .mat-grid { grid-template-columns: repeat(2, 1fr); }
  .process-steps { flex-wrap: wrap; gap: 32px; }
  .step { flex: 1 1 40%; }
  .section-inner { padding: 0 24px; }
}
</style>
