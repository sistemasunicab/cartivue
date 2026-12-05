<script setup>
    import { RouterView } from 'vue-router'
</script>

<template>
  <main class="main-content">
    <router-view />
  </main>
</template>

<style scoped>
    .main-content {
        flex: 1;
        background: #f0f0f0;
        padding: 30px;
        overflow-y: auto;
    }
</style>