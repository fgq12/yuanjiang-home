<template>
  <div class="page">
    <!-- Hero -->
    <section class="page-hero">
      <div class="hero-content">
        <p class="section-label">CONTACT US</p>
        <h1>联系我们</h1>
        <p class="subtitle">期待与您相遇，共筑理想之家</p>
      </div>
    </section>

    <!-- 主体 -->
    <section class="section main">
      <div class="section-inner">
        <div class="contact-grid">
          <!-- 左侧信息 -->
          <div class="info-panel">
            <h2>源匠家居</h2>
            <p class="info-tagline">源头工厂 · 高端定制</p>
            <p class="info-desc">我们深耕家居制造二十年，为全球 50+ 国家和地区的客户提供从设计、打样到量产的完整解决方案。欢迎您随时来访或致电咨询。</p>
            <div class="info-list">
              <div class="info-item">
                <span class="info-icon">📍</span>
                <div>
                  <p class="info-label">工厂地址</p>
                  <p>广东省佛山市顺德区龙江镇<br/>家具产业园区 88 号</p>
                </div>
              </div>
              <div class="info-item">
                <span class="info-icon">📞</span>
                <div>
                  <p class="info-label">联系电话</p>
                  <p>400-888-9999</p>
                </div>
              </div>
              <div class="info-item">
                <span class="info-icon">✉️</span>
                <div>
                  <p class="info-label">电子邮箱</p>
                  <p>contact@yuanjianghome.com</p>
                </div>
              </div>
              <div class="info-item">
                <span class="info-icon">🕐</span>
                <div>
                  <p class="info-label">工作时间</p>
                  <p>周一至周六 8:30 – 18:00</p>
                </div>
              </div>
            </div>
          </div>
          <!-- 右侧表单 -->
          <div class="form-panel">
            <h3>在线咨询</h3>
            <p class="form-desc">请填写以下信息，我们将在 1 个工作日内与您联系。</p>
            <form @submit.prevent="handleSubmit" class="contact-form">
              <div class="form-row">
                <div class="form-group">
                  <label>联系人 <span class="required">*</span></label>
                  <input v-model="form.contact_name" type="text" placeholder="请输入姓名" required />
                </div>
                <div class="form-group">
                  <label>联系电话 <span class="required">*</span></label>
                  <input v-model="form.phone" type="tel" placeholder="请输入电话" required />
                </div>
              </div>
              <div class="form-row">
                <div class="form-group">
                  <label>公司 / 品牌</label>
                  <input v-model="form.company" type="text" placeholder="请输入公司或品牌名称" />
                </div>
                <div class="form-group">
                  <label>项目类型 <span class="required">*</span></label>
                  <select v-model="form.project_type" required>
                    <option value="" disabled>请选择</option>
                    <option>全屋定制</option>
                    <option>酒店工程</option>
                    <option>样板房</option>
                    <option>商业空间</option>
                    <option>经销商合作</option>
                    <option>其他</option>
                  </select>
                </div>
              </div>
              <div class="form-row">
                <div class="form-group">
                  <label>预计数量</label>
                  <input v-model="form.quantity" type="text" placeholder="如：100套 / 500件" />
                </div>
                <div class="form-group">
                  <label>交付城市 <span class="required">*</span></label>
                  <input v-model="form.city" type="text" placeholder="请输入交付城市" required />
                </div>
              </div>
              <div class="form-group">
                <label>预算区间</label>
                <select v-model="form.budget">
                  <option value="" disabled>请选择预算范围</option>
                  <option>10 万以下</option>
                  <option>10 – 30 万</option>
                  <option>30 – 100 万</option>
                  <option>100 – 500 万</option>
                  <option>500 万以上</option>
                </select>
              </div>
              <div class="form-group">
                <label>需求说明 <span class="required">*</span></label>
                <textarea v-model="form.description" rows="4" placeholder="请描述您的详细需求，如风格偏好、材质要求、特殊工艺等…" required></textarea>
              </div>
              <button type="submit" class="btn-submit" :disabled="submitting">
                {{ submitting ? '提交中…' : '提交需求' }}
              </button>
              <p v-if="submitted" class="msg-success">✓ 提交成功！我们将在 1 个工作日内与您联系。</p>
              <p v-if="errorMsg" class="msg-error">{{ errorMsg }}</p>
            </form>
          </div>
        </div>
      </div>
    </section>

    <!-- 地址 -->
    <section class="section map-section">
      <div class="map-placeholder">
        <p class="map-address">📍 广东省佛山市顺德区龙江镇家具产业园区 88 号</p>
      </div>
    </section>
  </div>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { API_BASE } from '../config.js'

const form = reactive({
  contact_name: '',
  phone: '',
  company: '',
  project_type: '',
  quantity: '',
  city: '',
  budget: '',
  description: '',
})

const submitting = ref(false)
const submitted = ref(false)
const errorMsg = ref('')

async function handleSubmit() {
  submitting.value = true
  errorMsg.value = ''
  try {
    const res = await fetch(`${API_BASE}/api/contract/`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(form),
    })
    if (!res.ok) {
      const data = await res.json()
      throw new Error(Object.values(data).flat().join('; ') || '提交失败')
    }
    submitted.value = true
    Object.keys(form).forEach(k => (form[k] = ''))
    setTimeout(() => (submitted.value = false), 5000)
  } catch (e) {
    errorMsg.value = e.message || '网络错误，请稍后重试'
  } finally {
    submitting.value = false
  }
}
</script>

<style scoped>
.page-hero {
  padding: 180px 60px 100px;
  text-align: center;
  background: #080808;
  border-bottom: 1px solid rgba(255,255,255,0.04);
}
.page-hero h1 {
  font-size: 42px;
  font-weight: 200;
  color: #fff;
  letter-spacing: 10px;
  margin-bottom: 16px;
}
.section-label {
  font-size: 12px;
  letter-spacing: 6px;
  color: #c9a96e;
  margin-bottom: 24px;
  font-weight: 400;
}
.subtitle {
  color: rgba(255,255,255,0.35);
  font-size: 14px;
  font-weight: 300;
  letter-spacing: 4px;
}

.section { padding: 100px 0; }
.section-inner { max-width: 1200px; margin: 0 auto; padding: 0 60px; }

.main { background: #0a0a0a; }
.contact-grid {
  display: grid;
  grid-template-columns: 0.9fr 1.1fr;
  gap: 72px;
  align-items: flex-start;
}

/* Info panel */
.info-panel h2 {
  font-size: 28px;
  font-weight: 200;
  color: #fff;
  letter-spacing: 8px;
  margin-bottom: 10px;
}
.info-tagline {
  font-size: 13px;
  color: #c9a96e;
  letter-spacing: 4px;
  margin-bottom: 28px;
}
.info-desc {
  font-size: 14px;
  color: rgba(255,255,255,0.4);
  line-height: 1.9;
  font-weight: 300;
  margin-bottom: 36px;
}
.info-list { display: flex; flex-direction: column; gap: 28px; }
.info-item { display: flex; gap: 16px; align-items: flex-start; }
.info-icon { font-size: 18px; flex-shrink: 0; margin-top: 2px; }
.info-label {
  font-size: 11px;
  color: rgba(255,255,255,0.3);
  letter-spacing: 3px;
  margin-bottom: 5px;
  text-transform: uppercase;
}
.info-item p:last-child {
  font-size: 14px;
  color: rgba(255,255,255,0.6);
  font-weight: 300;
  line-height: 1.7;
}

/* Form */
.form-panel {
  background: #0d0d0d;
  padding: 52px 48px;
  border: 1px solid rgba(255,255,255,0.06);
}
.form-panel h3 {
  font-size: 20px;
  font-weight: 300;
  color: #fff;
  letter-spacing: 4px;
  margin-bottom: 8px;
}
.form-desc {
  font-size: 13px;
  color: rgba(255,255,255,0.3);
  margin-bottom: 32px;
  font-weight: 300;
}
.contact-form { display: flex; flex-direction: column; gap: 18px; }
.form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
.form-group { display: flex; flex-direction: column; gap: 7px; }
.form-group label {
  font-size: 12px;
  color: rgba(255,255,255,0.45);
  letter-spacing: 2px;
  font-weight: 300;
}
.required { color: #c9a96e; }
.form-group input,
.form-group select,
.form-group textarea {
  padding: 13px 16px;
  background: #111;
  border: 1px solid rgba(255,255,255,0.08);
  color: #fff;
  font-size: 14px;
  font-weight: 300;
  font-family: inherit;
  outline: none;
  transition: border-color 0.3s, background 0.3s;
  border-radius: 0;
  appearance: none;
}
.form-group select {
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%23666' fill='none' stroke-width='1.5'/%3E%3C/svg%3E");
  background-repeat: no-repeat;
  background-position: right 16px center;
  padding-right: 40px;
  cursor: pointer;
}
.form-group select option {
  background: #111;
  color: #fff;
}
.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
  border-color: rgba(201,169,110,0.4);
  background: #161616;
}
.form-group textarea { resize: vertical; min-height: 100px; }
.btn-submit {
  padding: 15px 0;
  background: #c9a96e;
  color: #0a0a0a;
  border: none;
  font-size: 14px;
  letter-spacing: 6px;
  font-weight: 400;
  cursor: pointer;
  transition: background 0.3s, letter-spacing 0.3s;
  margin-top: 10px;
}
.btn-submit:hover { background: #d4b87a; letter-spacing: 8px; }
.btn-submit:disabled { opacity: 0.5; cursor: not-allowed; }
.msg-success { color: #5cb85c; font-size: 13px; text-align: center; margin-top: 12px; letter-spacing: 1px; }
.msg-error { color: #d9534f; font-size: 13px; text-align: center; margin-top: 12px; }

/* Map */
.map-section { padding: 0; background: #0a0a0a; }
.map-placeholder {
  width: 100%;
  height: 240px;
  background: #0d0d0d;
  display: flex;
  align-items: center;
  justify-content: center;
  border-top: 1px solid rgba(255,255,255,0.04);
}
.map-address {
  font-size: 14px;
  color: rgba(255,255,255,0.3);
  letter-spacing: 3px;
  font-weight: 300;
}

@media (max-width: 768px) {
  .contact-grid { grid-template-columns: 1fr; gap: 40px; }
  .form-row { grid-template-columns: 1fr; }
  .form-panel { padding: 36px 24px; }
  .section-inner { padding: 0 24px; }
}
</style>
