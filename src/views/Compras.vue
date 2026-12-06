<script setup>
import { ref, onMounted } from 'vue'
import HeaderModule from '../components/HeaderModule.vue'

const stats = ref({
  productosActivos: 0,
  stockBajo: 0,
  valorTotal: 0
})

const mostrarModal = ref(false)

onMounted(async () => {
  // Llamar a tu API PHP
  const response = await fetch('/api/inventario/stats.php')
  stats.value = await response.json()
})
</script>

<template>
  <div class="inventario-view">
    <HeaderModule />
    
    <div class="stats-grid">
      <div class="stat-card">
        <h3>Productos activos</h3>
        <p class="stat-number">{{ stats.productosActivos }}</p>
      </div>
      <div class="stat-card alerta">
        <h3>Stock bajo</h3>
        <p class="stat-number">{{ stats.stockBajo }}</p>
      </div>
      <div class="stat-card">
        <h3>Valor total</h3>
        <p class="stat-number">${{ stats.valorTotal }}</p>
      </div>
    </div>
    
    <button class="btn-primary" @click="mostrarModal = true">
      ➕ Nuevo producto
    </button>
    
    <!-- Aquí iría la tabla de inventario -->
  </div>
</template>

<style scoped>
.inventario-view {
  background: white;
  padding: 25px;
  border-radius: 10px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.05);
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  margin: 25px 0;
}

.stat-card {
  background: #f8f9fa;
  padding: 20px;
  border-radius: 8px;
  border-left: 4px solid #2d5016;
}

.stat-card.alerta {
  border-left-color: #dc3545;
  background: #fff5f5;
}

.stat-number {
  font-size: 32px;
  font-weight: bold;
  color: #2d5016;
  margin-top: 10px;
}

.btn-primary {
  background: #2d5016;
  color: white;
  padding: 12px 24px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-size: 15px;
}
</style>