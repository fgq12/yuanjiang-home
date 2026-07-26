<template>
  <button class="back-top" :class="{ visible: visible }" @click="scrollToTop" aria-label="返回顶部">
    <span class="arrow">↑</span>
  </button>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'

const visible = ref(false)

function onScroll() {
  visible.value = window.scrollY > 400
}

function scrollToTop() {
  window.scrollTo({ top: 0, behavior: 'smooth' })
}

onMounted(() => window.addEventListener('scroll', onScroll))
onUnmounted(() => window.removeEventListener('scroll', onScroll))
</script>

<style scoped>
.back-top {
  position: fixed;
  bottom: 40px;
  right: 40px;
  z-index: 99;
  width: 44px;
  height: 44px;
  border: 1px solid rgba(201, 169, 110, 0.3);
  background: rgba(13, 13, 13, 0.85);
  backdrop-filter: blur(8px);
  color: #c9a96e;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  opacity: 0;
  pointer-events: none;
  transition: opacity 0.3s, border-color 0.3s;
}
.back-top.visible {
  opacity: 1;
  pointer-events: auto;
}
.back-top:hover {
  border-color: #c9a96e;
  background: rgba(13, 13, 13, 0.95);
}
.arrow {
  font-size: 18px;
  line-height: 1;
}
</style>
