<script setup>
    //import { RouterLink } from 'vue-router'
    import { ref } from 'vue'

    //Esto es como los parámetros que recibe este componente desde otro componente
    defineProps({
        abierto: {
            type: Boolean,
            default: false
        }
    })

    //Esto es como los parámetros que se envían desde este componente a otro componente
    //Pero cada parámetro realmente es un evento, como un click o un change
    const emit = defineEmits(['cerrar'])
    const submenuAbierto = ref(false)

    const cerrarEnMovil = () => {
        // Solo cerrar si estamos en móvil
        if (window.innerWidth <= 768) {
            emit('cerrar')
        }
    }

    const toggleSubmenu = () => {
        submenuAbierto.value = !submenuAbierto.value
    }
</script>

<template>
    <aside class="sidebar" :class="{ 'sidebar-abierto': abierto }">
        <nav>
            <ul>
                <li>
                    <!-- <router-link to="/inventario" class="menu-item tiene-submenu" @click="toggleSubmenu">
                    <span class="icon">📦</span>
                    <span>Inventarios y almacenes</span>
                    </router-link> -->
                    <div class="menu-item tiene-submenu" @click="toggleSubmenu">
                        <span class="icon">📦</span>
                        <span>Inventarios y almacenes</span>
                        <span class="flecha" :class="{ rotada: submenuAbierto }">▼</span>
                    </div>
                    <!-- Submenu -->
                    <ul v-show="submenuAbierto" class="submenu">
                        <li>
                            <router-link to="/inventario/animales" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">🐄</span> 
                                <span>Animales</span>
                            </router-link>
                        </li>
                        <li>
                            <router-link to="/inventario/cultivos" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">🌾</span> 
                                <span>Cultivos</span>
                            </router-link>
                        </li>
                        <li>
                            <router-link to="/inventario/insumos-ganaderos" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">🐑</span> 
                                <span>Insumos ganaderos</span>
                            </router-link>
                        </li>
                        <li>
                            <router-link to="/inventario/insumos-agricolas" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">🌱</span> 
                                <span>Insumos agrícolas</span>
                            </router-link>
                        </li>
                        <li>
                            <router-link to="/inventario/maquinaria" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">🚜</span> 
                                <span>Maquinaria</span>
                            </router-link>
                        </li>
                        <li>
                            <router-link to="/inventario/herramientas" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">🔧</span> 
                                <span>Herramientas</span>
                            </router-link>
                        </li>
                        <li>
                            <router-link to="/inventario/repuestos" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">⚙️</span> 
                                <span>Repuestos</span>
                            </router-link>
                        </li>
                        <li>
                            <router-link to="/inventario/medicamentos" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">💊</span> 
                                <span>Medicamentos</span>
                            </router-link>
                        </li>
                        <li>
                            <router-link to="/inventario/combustibles" class="submenu-item" @click="cerrarEnMovil">
                                <span class="icon">⛽</span> 
                                <span>Combustibles</span>
                            </router-link>
                        </li>
                    </ul>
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
        gap: 10px;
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
        /* filter: grayscale(100%) brightness(0.8); */
        filter: brightness(0.9) saturate(10%) invert(40%) sepia(50%) saturate(300%) hue-rotate(70deg);
    }

    .tiene-submenu {
        position: relative;
    }

    .flecha {
        margin-left: auto;
        font-size: 12px;
        transition: transform 0.3s;
    }

    .flecha.rotada {
        transform: rotate(180deg);
    }

    /* Submenu */
    .submenu {
        background: rgba(0, 0, 0, 0.05);
        padding: 5px 0;
    }

    .submenu-item {
        display: flex;
        gap: 10px;
        padding: 5px 10px 5px 25px;
        text-decoration: none;
        color: #555;
        font-size: 0.9rem;
        font-weight: 500;
        transition: all 0.2s;
    }

    .submenu-item:hover {
        background: rgba(255, 255, 255, 0.4);
        color: #2d5016;
    }

    .submenu-item.router-link-active {
        background: rgba(45, 80, 22, 0.1);
        color: #2d5016;
        font-weight: 600;
        border-left: 3px solid #2d5016;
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