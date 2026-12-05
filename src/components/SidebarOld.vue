<script setup>
    //import { RouterLink } from 'vue-router'
    defineProps({
        abierto: {
            type: Boolean,
            default: false
        }
    })

    const emit = defineEmits(['cerrar'])

    const cerrarEnMovil = () => {
        // Solo cerrar si estamos en móvil
        if (window.innerWidth <= 768) {
            emit('cerrar')
        }
    }
</script>

<template>
  <aside class="sidebar" :class="{ 'sidebar-abierto': abierto }">
    <nav>
      <ul>
        <li>
          <router-link to="/inventario" class="menu-item" @click="cerrarEnMovil">
            <span class="icon">📦</span>
            <span>Inventarios y almacenes</span>
          </router-link>
        </li>
        <li>
          <router-link to="/compras" class="menu-item" @click="cerrarEnMovil">
            <span class="icon">🛒</span>
            <span>Compras y proveedores</span>
          </router-link>
        </li>
        <li>
          <router-link to="/ventas" class="menu-item" @click="cerrarEnMovil">
            <span class="icon">💰</span>
            <span>Ventas y clientes</span>
          </router-link>
        </li>
      </ul>
    </nav>
  </aside>
</template>

<style scoped>
    .sidebar {
        width: 280px;
        background: #f5d7a1;
        padding: 10px 0;
        min-height: calc(100vh - 130px);
    }

    .sidebar ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    .menu-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 10px 10px;
        text-decoration: none;
        color: #333;
        font-size: 1rem;
        font-weight: 500;
        text-align: left;
        transition: background 0.2s;
    }

    .menu-item:hover {
        background: rgba(255,255,255,0.3);
    }

    .menu-item.router-link-active {
        background: rgba(255,255,255,0.5);
        border-left: 4px solid #2d5016;
    }

    .icon {
        font-size: 22px;
        flex-shrink: 0; /* ← Evita que el ícono se encoja */
    }

    @media (max-width: 768px) {
        .sidebar {
            position: absolute;
            top: 0;
            left: 0;
            height: 100%;
            z-index: 999;
            transform: translateX(-100%); /* Oculto por defecto */
            box-shadow: 2px 0 8px rgba(0, 0, 0, 0.2);
            min-height: auto;
        }
        
        .sidebar-abierto {
            transform: translateX(0); /* Visible cuando está abierto */
        }
    }
</style>