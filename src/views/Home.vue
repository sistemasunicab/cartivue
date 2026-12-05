<script setup>
</script>

<template>
    <div class="bienvenida">
        <div class="contenido">
            <img src="/src/assets/bienvenido.jpg" alt="Bienvenido" class="imagen">
        </div>
        </div>
</template>

<style scoped>
    .bienvenida {
        display: flex;
        align-items: center;
        justify-content: center;
        min-height: 100%;
        padding: 40px;
    }

    .contenido {
        text-align: center;
        max-width: 600px;
    }

    .imagen {
        width: 100%;
        max-width: 500px;
        height: auto;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        margin-bottom: 30px;
    }
</style>