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
    path: '/inventario',
    name: 'Inventario',
    component: () => import('../views/Inventario.vue')
  }/*,
  {
    path: '/compras',
    name: 'Compras',
    component: () => import('../views/ComprasView.vue')
  },
  {
    path: '/ventas',
    name: 'Ventas',
    component: () => import('../views/VentasView.vue')
  }*/
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router