<script setup>
    defineProps({
    modo: {
        type: String,
        //default: 'crear',
        validator: (v) => ['', 'consultar-n', 'consultar-p', 'consultar-m'].includes(v)
    }
    })

    defineEmits(['cambiar-modo'])
</script>

<template>
  <div class="barra-acciones">
    <button 
      class="btn btn-consultar" 
      :class="{ activo: modo === 'consultar-n' }"
      @click="$emit('cambiar-modo', 'consultar-n')"
    >
      Nacimientos
    </button>
    <button 
      class="btn btn-consultar" 
      :class="{ activo: modo === 'consultar-p' }"
      @click="$emit('cambiar-modo', 'consultar-p')"
    >
      Partos
    </button>
    <button 
      class="btn btn-consultar" 
      :class="{ activo: modo === 'consultar-m' }"
      @click="$emit('cambiar-modo', 'consultar-m')"
    >
      Medicamentos
    </button>
  </div>
</template>

<style scoped>
    .barra-acciones {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 15px;
        margin-bottom: 20px;
    }

    .btn {
        padding: 14px 30px;
        border-radius: 10px;
        font-size: 18px;
        font-weight: 600;
        cursor: pointer;
        border: 2px solid transparent;
        transition: all 0.2s;
    }

    .btn-crear {
        background: #31543C;
        color: white;
        border-color: #1e3a0f;
    }

    .btn-crear:hover {
        background: #1e3a0f;
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(45, 80, 22, 0.3);
    }

    .btn-consultar {
        background: #f5b800;
        color: #333;
        border-color: #d4a000;
    }

    .btn-consultar:hover {
        background: #e0a800;
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(245, 184, 0, 0.3);
    }

    @media (max-width: 768px) {
        .barra-acciones {
            grid-template-columns: 1fr 1fr;
        }
        
        .btn {
            padding: 12px 20px;
            font-size: 16px;
        }
    }
</style>