import { createRouter, createWebHistory } from 'vue-router'
import Home from '../views/Home.vue'
import Login from '../views/Login.vue'

const routes = [
  {
    path: '/',
    name: 'Login',
    component: Login
  },
  {
    path: '/Inicio',
    name: 'HomeSysDataCarti',
    component: Home
  },
  {
    path: '/inventario/animales',
    name: 'InventarioAnimales',
    component: () => import('../views/inventario/Animales.vue'),
    meta: {
      icono: '🐄',
      titulo: 'Gestión de inventarios de animales'
    }
  },
  {
    path: '/inventario/cultivos',
    name: 'InventarioCultivos',
    component: () => import('../views/General.vue'),
    meta: {
      icono: '🌾',
      titulo: 'Gestión de inventarios de cultivos'
    }
  },
  {
    path: '/inventario/insumos-ganaderos',
    name: 'InventarioInsumosGanaderos',
    component: () => import('../views/General.vue'),
    meta: {
      icono: '🐑',
      titulo: 'Gestión de inventarios de insumos ganaderos'
    }
  },
  {
    path: '/inventario/insumos-agricolas',
    name: 'InventarioInsumosAgricolas',
    component: () => import('../views/General.vue'),
    meta: {
      icono: '🌱',
      titulo: 'Gestión de inventarios de insumos agrícolas'
    }
  },
  {
    path: '/inventario/maquinaria',
    name: 'InventarioMaquinaria',
    component: () => import('../views/General.vue'),
    meta: {
      icono: '🚜',
      titulo: 'Gestión de inventarios de maquinaria'
    }
  },
  {
    path: '/inventario/herramientas',
    name: 'InventarioHerramientas',
    component: () => import('../views/General.vue'),
    meta: {
      icono: '🔧',
      titulo: 'Gestión de inventarios de herramienta'
    }
  },
  {
    path: '/inventario/insumos-mantenimiento',
    name: 'InventarioInsumosMantenimiento',
    component: () => import('../views/General.vue'),
    meta: {
      icono: '⚙️',
      titulo: 'Gestión de inventarios de insumos de mantenimiento'
    }
  },
  {
    path: '/compras',
    name: 'Compras',
    //component: () => import('../views/Compras.vue'),
    component: () => import('../views/General.vue'),
    meta: {
      icono: '🛒',
      titulo: 'Gestión de compras y proveedores'
    }
  },
  {
    path: '/ventas',
    name: 'Ventas',
    component: () => import('../views/General.vue'),
    meta: {
      icono: '💰',
      titulo: 'Gestión de ventas y clientes'
    }
  }
]

const router = createRouter({
  history: createWebHistory(import.meta.env.VITE_ROUTER_BASE),
  routes
})

export default router