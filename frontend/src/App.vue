<template>
  <div id="app">
    <NavBar />
    <main>
      <router-view v-slot="{ Component }">
        <transition name="fade" mode="out-in">
          <component :is="Component" />
        </transition>
      </router-view>
    </main>
    <footer class="site-footer">
      <div class="footer-inner">
        <div class="footer-brand">
          <img src="@/assets/logo-full.svg" alt="源匠家居" class="footer-logo" />
          <p>源头工厂 · 高端定制 · 直供全球</p>
        </div>
        <div class="footer-links">
          <router-link to="/">首页</router-link>
          <router-link to="/products">产品</router-link>
          <router-link to="/factory">工厂</router-link>
          <router-link to="/custom">定制</router-link>
          <router-link to="/contact">联系</router-link>
        </div>
        <p class="footer-copy">&copy; 2026 源匠家居 YuanJiang Home. All rights reserved.</p>
      </div>
    </footer>
    <BackTop />
  </div>
</template>

<script setup>
import NavBar from './components/NavBar.vue'
import BackTop from './components/BackTop.vue'
</script>

<style scoped>
.site-footer {
  background: #0a0a0a;
  padding: 60px 0 40px;
  border-top: 1px solid rgba(255,255,255,0.05);
}
.footer-inner {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 60px;
  text-align: center;
}
.footer-brand { margin-bottom: 32px; }
.footer-logo {
  height: 30px;
  width: auto;
  display: block;
  margin: 0 auto;
  filter: brightness(0.9);
}
.footer-brand p {
  font-size: 12px;
  color: rgba(255,255,255,0.35);
  margin-top: 8px;
  letter-spacing: 3px;
}
.footer-links {
  display: flex;
  justify-content: center;
  gap: 32px;
  margin-bottom: 32px;
}
.footer-links a {
  font-size: 13px;
  color: rgba(255,255,255,0.4);
  letter-spacing: 2px;
  font-weight: 300;
  transition: color 0.3s;
}
.footer-links a:hover { color: #c9a96e; }
.footer-links a.router-link-exact-active { color: #c9a96e; }
.footer-copy {
  font-size: 12px;
  color: rgba(255,255,255,0.25);
  font-weight: 300;
  letter-spacing: 1px;
}

/* 路由过渡动画 */
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.25s ease;
}
.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}

@media (max-width: 768px) {
  .footer-inner { padding: 0 24px; }
  .footer-links { gap: 20px; flex-wrap: wrap; }
}
</style>
