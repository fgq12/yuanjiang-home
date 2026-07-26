<template>
  <div class="page">
    <section class="page-hero">
      <div class="hero-bg" :style="{ backgroundImage: `url(${heroBg})` }"></div>
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <p class="section-label">CUSTOMIZATION</p>
        <h1>高端定制</h1>
        <p class="subtitle">您的想象，我们的专业</p>
      </div>
    </section>

    <!-- 优势 -->
    <section class="section advantage">
      <div class="section-inner">
        <div class="adv-banner">
          <p>从一块板材到一个家，我们提供全链路定制服务。<br/>设计 + 生产 + 安装，一站式解决。</p>
        </div>
      </div>
    </section>

    <!-- 流程 -->
    <section class="section flow">
      <div class="section-inner">
        <p class="section-label center">CUSTOM PROCESS</p>
        <h2 class="section-title">定制流程</h2>
        <div class="flow-steps">
          <div class="flow-step" v-for="(step, i) in steps" :key="i">
            <div class="flow-num">
              <span>{{ String(i + 1).padStart(2, '0') }}</span>
              <div class="flow-line" v-if="i < steps.length - 1"></div>
            </div>
            <div class="flow-body">
              <h3>{{ step.title }}</h3>
              <p>{{ step.desc }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 范围 -->
    <section class="section scope">
      <div class="section-inner">
        <p class="section-label center">SCOPE OF CUSTOMIZATION</p>
        <h2 class="section-title">可定制范围</h2>
        <div class="scope-grid">
          <div class="scope-card" v-for="s in scopes" :key="s.title">
            <div class="scope-icon">◆</div>
            <div>
              <h3>{{ s.title }}</h3>
              <p>{{ s.desc }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- 案例 -->
    <section class="section examples">
      <div class="section-inner">
        <p class="section-label center">CUSTOM PROJECTS</p>
        <h2 class="section-title">定制案例</h2>
        <div class="ex-grid">
          <div class="ex-card" v-for="e in examples" :key="e.title">
            <div class="ex-img" :style="{ backgroundImage: `url(${e.img})` }"></div>
            <div class="ex-info">
              <p class="ex-type">{{ e.type }}</p>
              <h3>{{ e.title }}</h3>
              <p>{{ e.desc }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- FAQ -->
    <section class="section faq">
      <div class="section-inner">
        <p class="section-label center">FAQ</p>
        <h2 class="section-title">常见问题</h2>
        <div class="faq-list">
          <div class="faq-item" v-for="(faq, i) in faqs" :key="i" @click="faq.open = !faq.open">
            <div class="faq-head">
              <span class="faq-q">Q</span>
              <h3>{{ faq.q }}</h3>
              <span class="faq-arrow" :class="{ open: faq.open }">▾</span>
            </div>
            <div class="faq-body" v-show="faq.open">
              <p>{{ faq.a }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { reactive } from 'vue'

const heroBg = 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=1920&q=80'
const steps = [
  { title: '需求沟通', desc: '一对一深度交流，了解生活习惯、审美偏好与空间条件。' },
  { title: '方案设计', desc: '资深设计师出图，提供 3D 效果图，所见即所得。' },
  { title: '选材确认', desc: '亲临工厂或线上选择板材、五金、面料等材料。' },
  { title: '精密生产', desc: '进入自有工厂排产，德国设备精密加工，全程可追溯。' },
  { title: '安装交付', desc: '专业安装团队上门，精细化安装，确保完美落地。' },
]
const scopes = [
  { title: '全屋定制', desc: '从入户玄关到卧室衣帽间，整体规划空间利用' },
  { title: '尺寸定制', desc: '异形空间、特殊尺寸均可定制，不受标准限制' },
  { title: '材质定制', desc: '进口实木、岩板、皮革等多种高端材质可选' },
  { title: '颜色定制', desc: '提供潘通色卡对照，精准匹配您的家居色调' },
  { title: '五金定制', desc: '百隆、海蒂诗等国际品牌五金件自由搭配' },
  { title: '风格定制', desc: '现代、极简、轻奢、新中式等多种风格任选' },
]
const examples = [
  { type: '全屋定制', title: '杭州钱塘江畔大平层', desc: '480㎡ 现代极简风格，整屋木作 + 软装一体化交付。', img: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=600&q=80' },
  { type: '商业空间', title: '成都太古里旗舰展厅', desc: '1200㎡ 商业展示空间，定制展柜与陈列系统。', img: 'https://images.unsplash.com/photo-1615874694520-474822394e73?w=600&q=80' },
]
const faqs = reactive([
  { q: '定制周期一般需要多长时间？', a: '根据项目规模和复杂度，一般全屋定制周期为 30-60 天。其中设计确认约 7 天，生产制造约 20-40 天，安装约 3-7 天。我们会根据您的具体需求给出精确时间表。', open: false },
  { q: '是否可以来工厂实地考察？', a: '当然可以。我们欢迎所有客户莅临工厂参观，亲身感受我们的生产规模与工艺水平。请提前致电预约，我们将安排专人接待。', open: false },
  { q: '定制产品的价格如何计算？', a: '价格根据材料、工艺复杂度、尺寸和数量综合计算。作为源头工厂，我们的价格通常比品牌门店低 30%-50%。我们提供免费上门量尺和设计方案，确认后给出详细报价单。', open: false },
  { q: '售后服务如何保障？', a: '我们提供 5 年核心部件质保和终身维护服务。质保期内非人为损坏免费维修，质保期外仅收取材料成本费。安装完成后 30 天内不满意可免费调整。', open: false },
  { q: '异地客户如何合作？', a: '我们支持全国物流配送，拥有专业的安装团队网络覆盖 200+ 城市。异地客户可通过视频会议进行方案沟通，我们提供详细的产品安装指导手册。', open: false },
])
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
.section-inner { max-width: 1000px; margin: 0 auto; padding: 0 60px; }
.section-title { font-size: 34px; font-weight: 200; color: #fff; letter-spacing: 6px; text-align: center; margin-bottom: 60px; }

/* Advantage */
.advantage { background: #080808; }
.adv-banner { text-align: center; padding: 60px; border: 1px solid rgba(201,169,110,0.15); background: rgba(201,169,110,0.02); }
.adv-banner p { font-size: 17px; color: rgba(255,255,255,0.55); line-height: 2; font-weight: 300; letter-spacing: 3px; }

/* Flow */
.flow { background: #0a0a0a; }
.flow-steps { display: flex; flex-direction: column; }
.flow-step { display: flex; gap: 40px; align-items: flex-start; }
.flow-num { display: flex; flex-direction: column; align-items: center; min-width: 60px; }
.flow-num span { font-size: 28px; font-weight: 100; color: #c9a96e; font-family: 'Georgia', serif; }
.flow-line { width: 1px; flex: 1; min-height: 52px; background: rgba(201,169,110,0.15); margin-top: 12px; }
.flow-body { padding-bottom: 48px; }
.flow-body h3 { font-size: 20px; font-weight: 300; color: #fff; letter-spacing: 3px; margin-bottom: 10px; }
.flow-body p { font-size: 14px; color: rgba(255,255,255,0.4); line-height: 1.8; font-weight: 300; }

/* Scope */
.scope { background: #080808; border-top: 1px solid rgba(255,255,255,0.03); }
.scope-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
.scope-card { display: flex; gap: 20px; align-items: flex-start; padding: 32px 28px; background: #0d0d0d; border: 1px solid rgba(255,255,255,0.04); transition: border-color 0.3s; }
.scope-card:hover { border-color: rgba(201,169,110,0.2); }
.scope-icon { font-size: 18px; color: #c9a96e; margin-top: 3px; flex-shrink: 0; }
.scope-card h3 { font-size: 16px; font-weight: 300; color: #fff; letter-spacing: 2px; margin-bottom: 6px; }
.scope-card p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.7; font-weight: 300; }

/* Examples */
.examples { background: #0a0a0a; }
.ex-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 32px; }
.ex-card { background: #0d0d0d; border: 1px solid rgba(255,255,255,0.04); overflow: hidden; transition: border-color 0.3s; }
.ex-card:hover { border-color: rgba(201,169,110,0.2); }
.ex-img { width: 100%; aspect-ratio: 4/3; background-size: cover; background-position: center; filter: brightness(0.75); transition: filter 0.5s; }
.ex-card:hover .ex-img { filter: brightness(1); }
.ex-info { padding: 24px; }
.ex-type { font-size: 11px; color: #c9a96e; letter-spacing: 3px; margin-bottom: 8px; }
.ex-info h3 { font-size: 18px; font-weight: 300; color: #fff; letter-spacing: 2px; margin-bottom: 8px; }
.ex-info p { font-size: 13px; color: rgba(255,255,255,0.4); line-height: 1.7; font-weight: 300; }

/* FAQ */
.faq { background: #080808; border-top: 1px solid rgba(255,255,255,0.03); }
.faq-list { display: flex; flex-direction: column; gap: 12px; }
.faq-item { background: #0d0d0d; border: 1px solid rgba(255,255,255,0.04); padding: 28px 32px; cursor: pointer; transition: border-color 0.3s; }
.faq-item:hover { border-color: rgba(201,169,110,0.15); }
.faq-head { display: flex; align-items: center; gap: 16px; }
.faq-q { font-size: 20px; color: #c9a96e; font-weight: 300; font-family: 'Georgia', serif; flex-shrink: 0; width: 28px; }
.faq-head h3 { flex: 1; font-size: 15px; font-weight: 300; color: #fff; letter-spacing: 2px; }
.faq-arrow { font-size: 16px; color: rgba(255,255,255,0.3); transition: transform 0.3s; }
.faq-arrow.open { transform: rotate(180deg); color: #c9a96e; }
.faq-body { margin-top: 20px; padding-top: 20px; border-top: 1px solid rgba(255,255,255,0.04); }
.faq-body p { font-size: 14px; color: rgba(255,255,255,0.4); line-height: 1.9; font-weight: 300; }

@media (max-width: 768px) {
  .scope-grid, .ex-grid { grid-template-columns: 1fr; }
  .flow-step { gap: 24px; }
  .ex-card h3 { font-size: 16px; }
  .section-inner { padding: 0 24px; }
}
</style>
