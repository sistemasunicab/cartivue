import { createRouter, createWebHistory } from 'vue-router'
import Home from '../views/Home.vue'

const routes = [
  {
    path: '/',
    //redirect: '/inventario'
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
    path: '/compras',
    name: 'Compras',
    component: () => import('../views/Compras.vue'),
    meta: {
      icono: '🛒',
      titulo: 'Gestión de compras y proveedores'
    }
  }/*,
  {
    path: '/ventas',
    name: 'Ventas',
    component: () => import('../views/VentasView.vue'),
    meta: {
      icono: '💰',
      titulo: 'Gestión de ventas y clientes'
    }
  }*/
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router