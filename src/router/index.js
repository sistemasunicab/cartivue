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
      titulo: 'Gestión de inventarios de animales',
      clase: 'A',
      idClase: 1
    }
  },
  {
    path: '/inventario/cultivos',
    name: 'InventarioCultivos',
    component: () => import('../views/inventario/Cultivos.vue'),
    meta: {
      icono: '🌾',
      titulo: 'Gestión de inventarios de cultivos',
      clase: 'C',
      idClase: 2
    }
  },
  {
    path: '/inventario/insumos-ganaderos',
    name: 'InventarioInsumosGanaderos',
    component: () => import('../views/inventario/InsumosGanaderos.vue'),
    meta: {
      icono: '🐑',
      titulo: 'Gestión de inventarios de insumos ganaderos',
      clase: 'IG',
      idClase: 5
    }
  },
  {
    path: '/inventario/insumos-agricolas',
    name: 'InventarioInsumosAgricolas',
    component: () => import('../views/inventario/InsumosAgricolas.vue'),
    meta: {
      icono: '🌱',
      titulo: 'Gestión de inventarios de insumos agrícolas',
      clase: 'IA',
      idClase: 4
    }
  },
  {
    path: '/inventario/maquinaria',
    name: 'InventarioMaquinaria',
    component: () => import('../views/inventario/Maquinaria.vue'),
    meta: {
      icono: '🚜',
      titulo: 'Gestión de inventarios de maquinaria y herramientas',
      clase: 'MHR',
      idClase: 3
    }
  },
  {
    path: '/inventario/herramientas',
    name: 'InventarioHerramientas',
    component: () => import('../views/General.vue'),
    meta: {
      icono: '🔧',
      titulo: 'Gestión de inventarios de herramienta',
      clase: 'MHR',
      idClase: 3
    }
  },
  {
    path: '/inventario/insumos-mantenimiento',
    name: 'InventarioInsumosMantenimiento',
    component: () => import('../views/inventario/InsumosMantenimiento.vue'),
    meta: {
      icono: '⚙️',
      titulo: 'Gestión de inventarios de insumos de mantenimiento',
      clase: 'IM',
      idClase: 6
    }
  },
  {
    path: '/compras',
    name: 'Compras',
    component: () => import('../views/Compras.vue'),
    meta: {
      icono: '🛒',
      titulo: 'Gestión de compras y gastos',
      clase: 'COM',
      idClase: 7
    }
  },
  {
    path: '/ingresos',
    name: 'Ingresos',
    //component: () => import('../views/General.vue'),
    component: () => import('../views/Ingresos.vue'),
    meta: {
      icono: '💰',
      titulo: 'Gestión de ingresos',
      clase: 'ING',
      idClase: 8
    }
  },
  {
    path: '/historial/crear',
    name: 'CrearHistorial',
    //component: () => import('../views/historial/Crear.vue'),
    component: () => import('../views/General.vue'),
    meta: {
      icono: '➕',
      titulo: 'Crear historial de animales',
      clase: 'A',
      idClase: 1
    }
  },
  {
    path: '/historial/detalle',
    name: 'DetalleHistorial',
    //component: () => import('../views/historial/Detalle.vue'),
    component: () => import('../views/General.vue'),
    meta: {
      icono: '📝',
      titulo: 'Detalle historial de animales',
      clase: 'A',
      idClase: 1
    }
  }
]

const router = createRouter({
  history: createWebHistory(import.meta.env.VITE_ROUTER_BASE),
  routes
})

export default router