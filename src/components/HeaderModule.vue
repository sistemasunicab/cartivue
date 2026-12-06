<script setup>
    import { useRoute } from 'vue-router'

    const route = useRoute()
</script>

<template>
  <header class="encabezado-modulo">
    <span class="icono">{{ route.meta.icono }}</span>
    <h2 class="titulo">{{ route.meta.titulo }}</h2>
  </header>
</template>

<style scoped>
    .encabezado-modulo {
        display: flex;
        align-items: center;
        gap: 15px;
        padding: 20px 25px;
        background: white;
        border-radius: 10px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        margin-bottom: 25px;
    }

    .icono {
        font-size: 36px;
        filter: brightness(0.9) saturate(10%) invert(40%) sepia(50%) saturate(300%) hue-rotate(70deg);
    }

    .titulo {
        color: #2d5016;
        font-size: 24px;
        font-weight: 600;
        margin: 0;
    }
</style>