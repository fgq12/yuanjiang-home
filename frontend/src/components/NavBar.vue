<template>
  <header class="navbar" :class="{ scrolled: isScrolled }">
    <div class="navbar-inner">
      <router-link to="/" class="logo">
        <img src="@/assets/logo-icon.svg" alt="源匠家居" class="logo-icon" />
        <span class="logo-text">源匠家居</span>
      </router-link>
      <nav class="nav-links">
        <router-link v-for="item in navItems" :key="item.path" :to="item.path" class="nav-item" active-class="active">
          {{ item.label }}
        </router-link>
      </nav>
    </div>
  </header>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'

const navItems = [
  { label: '首页', path: '/' },
  { label: '产品', path: '/products' },
  { label: '工厂', path: '/factory' },
  { label: '定制', path: '/custom' },
  { label: '联系', path: '/contact' },
]

const isScrolled = ref(false)

function onScroll() {
  isScrolled.value = window.scrollY > 50
}

onMounted(() => window.addEventListener('scroll', onScroll))
onUnmounted(() => window.removeEventListener('scroll', onScroll))
</script>

<style scoped>
.navbar {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 100;
  padding: 0 60px;
  height: 80px;
  display: flex;
  align-items: center;
  transition: background 0.3s;
  background: transparent;
}
.navbar.scrolled {
  background: rgba(13, 13, 13, 0.92);
  backdrop-filter: blur(12px);
}

.navbar-inner {
  width: 100%;
  max-width: 1280px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.logo {
  display: flex;
  align-items: center;
  gap: 12px;
  text-decoration: none;
  color: #fff;
}
.logo-icon {
  width: 28px;
  height: 28px;
  flex-shrink: 0;
}
.logo-text {
  font-size: 22px;
  font-weight: 300;
  letter-spacing: 6px;
}

.nav-links {
  display: flex;
  gap: 48px;
}
.nav-item {
  text-decoration: none;
  color: rgba(255, 255, 255, 0.75);
  font-size: 14px;
  font-weight: 300;
  letter-spacing: 4px;
  padding: 6px 0;
  position: relative;
  transition: color 0.25s;
}
.nav-item::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 0;
  height: 1px;
  background: #c9a96e;
  transition: width 0.3s;
}
.nav-item:hover,
.nav-item.active {
  color: #c9a96e;
}
.nav-item:hover::after,
.nav-item.active::after {
  width: 100%;
}

@media (max-width: 768px) {
  .navbar { padding: 0 24px; }
  .nav-links { gap: 24px; }
  .nav-item { letter-spacing: 2px; font-size: 13px; }
  .logo-text { font-size: 18px; letter-spacing: 3px; }
  .logo-icon { width: 24px; height: 24px; }
}
</style>
