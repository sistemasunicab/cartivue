<script setup>
    import { ref, reactive, onMounted } from 'vue'
    import { apiGet, apiPost } from '../services/api'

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

    const menus = ref([])
    const cargando = ref(true)
    const error = ref(null)
    const submenusAbiertos = reactive({})

    const toggleSubmenu = (id) => {
        submenusAbiertos[id] = !submenusAbiertos[id]
    }

    const cerrarSiMovil = () => {
        if (window.innerWidth <= 768) {
            emit('cerrar')
        }
    }

    const idRol = ref({idRol: ''})
    const datos = localStorage.getItem('usuario')
    if (datos) {
        const parsed = JSON.parse(datos)
        idRol.idRol = parsed.idRol
    }

    // 1. Obtener menus (GET -> /api/listar_menus.php)
    const cargarMenus = async () => {
        cargando.value = true
        error.value = null

        try {
            const data = await apiPost('listar_menus.php', idRol)
            console.log('JSON recibido:', data)

            if (data.status === 'success') {
                menus.value = data.menus
                
                // Inicializar submenús cerrados
                menus.value.forEach(menu => {
                    if (menu.submenu && menu.submenu.length > 0) {
                        submenusAbiertos[menu.id] = false
                    }
                })
            } else {
                error.value = data.mensaje || 'Error al cargar el menú'
            }
        } catch (err) {
            error.value = err.message
            console.error('Error cargando menú:', err)
        } finally {
            cargando.value = false
        }
    }

    /*const cargarMenus = async () => {
        try {
            cargando.value = true
            menus.value = await menuService.obtenerMenus()
            
            // Inicializar submenús cerrados
            menus.value.forEach(menu => {
            if (menu.submenu.length > 0) {
                submenusAbiertos[menu.id] = false
            }
            })
        } catch (err) {
            error.value = 'No se pudo cargar el menú'
            console.error(err)
        } finally {
            cargando.value = false
        }
    }*/

    onMounted(cargarMenus)
</script>

<template>
  <!-- <aside class="sidebar" :class="{ abierto: abierto }"> -->
  <aside class="sidebar" :class="{ 'sidebar-abierto': abierto }">
    <nav>
      <ul v-if="menus.length > 0">
        <li v-for="menu in menus" :key="menu.id">
          <!-- Item con submenú -->
          <div 
            v-if="menu.submenu && menu.submenu.length > 0" 
            class="menu-item tiene-submenu" 
            @click="toggleSubmenu(menu.id)"
          >
            <span class="icon">{{ menu.icono }}</span>
            <span>{{ menu.nombre }}</span>
            <span class="flecha" :class="{ rotada: submenusAbiertos[menu.id] }">▼</span>
          </div>

          <!-- Item simple con enlace -->
          <router-link 
            v-else 
            :to="menu.ruta" 
            class="menu-item"
            @click="cerrarSiMovil"
          >
            <span class="icon">{{ menu.icono }}</span>
            <span>{{ menu.nombre }}</span>
          </router-link>

          <!-- Submenú -->
          <ul v-if="menu.submenu && menu.submenu.length > 0" v-show="submenusAbiertos[menu.id]" class="submenu">
            <li v-for="sub in menu.submenu" :key="sub.id">
              <router-link 
                :to="sub.ruta" 
                class="submenu-item" 
                @click="cerrarSiMovil"
              >
                <span class="icon">{{ sub.icono }}</span>
                <span>{{ sub.nombre }}</span>
              </router-link>
            </li>
          </ul>
        </li>
      </ul>

      <p v-else-if="cargando" class="loading-msg">Cargando menú...</p>
      <p v-else-if="error" class="error-msg">{{ error }}</p>
      <p v-else class="empty-msg">No hay menús disponibles</p>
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

    /* ... mismos estilos que ya tienes ... */

    .menu-item:hover .icono,
    .submenu-item:hover .icono {
        filter: none;
    }

    .error-msg {
        color: #dc3545;
        padding: 20px;
        text-align: center;
    }

    .loading-msg {
        color: #666;
        padding: 20px;
        text-align: center;
    }
</style>