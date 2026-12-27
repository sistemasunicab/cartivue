<script setup>
    import { ref, reactive, onMounted } from 'vue'
    import { useRouter } from 'vue-router'
    import { apiPost } from '../services/api'
    import ModalConfirmacion from './ModalConfirmacion.vue'

    defineEmits(['toggle-sidebar']) // ← Importante para que App.vue lo reciba

    const router = useRouter()
    const cargando = ref(false)
    const mostrarModal = ref(false)

    const usuario = reactive({
        nombre: ''
    })

    onMounted(() => {
        const datos = localStorage.getItem('usuario')
        if (datos) {
            const parsed = JSON.parse(datos)
            usuario.nombre = parsed.nombre
        }
    })

    const cerrarSesion = async () => {
        try {
            cargando.value = true
            await apiPost('logout.php', {})
        } catch (err) {
            console.error('Error al cerrar sesión:', err)
        } finally {
            localStorage.removeItem('usuario')
            cargando.value = false
            router.push('/')
        }
    }
</script>

<template>
  <header class="header">
    <!-- Botón hamburguesa (solo visible en móvil) -->
    <button class="btn-hamburguesa" @click="$emit('toggle-sidebar')" aria-label="Menú">
        <span class="linea"></span>
        <span class="linea"></span>
        <span class="linea"></span>
    </button>

    <div class="header-left">
        <img src="/src/assets/carti_explora.png" alt="CARTI EXPLORA" class="logo" @click="router.push('/Inicio')" style="cursor: pointer">
    </div>
    
    <h1 class="header-title">SysData CARTI</h1>
    
    <div class="header-right">
        <img src="/src/assets/natural.jpg" alt="100% Natural" class="sello">
        <span class="usuario-nombre">{{ usuario.nombre }}</span>
        <!-- <button class="btn-logout" @click="cerrarSesion" :disabled="cargando">
            {{ cargando ? 'Saliendo...' : 'Salir' }}
        </button> -->
        <button class="btn-logout" @click="mostrarModal = true">
          Salir
        </button>
    </div>

    <!-- Modal de confirmación -->
    <ModalConfirmacion
      :visible="mostrarModal"
      mensaje="¿Está seguro de cerrar sesión?"
      @cerrar="mostrarModal = false"
      @aceptar="cerrarSesion"
    />
  </header>
</template>

<style scoped>
    .header {
        background: #31543C;
        color: white;
        padding: 15px 30px;
        display: grid;
        grid-template-columns: 1fr auto 1fr;
        align-items: center;
        justify-content: space-between;
        border-radius: 15px 15px 0 0;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        position: relative;
    }

    .header-left {
        display: flex;
        align-items: center;
    }

    .logo {
        width: 50%;
    }

    .header-title {
        font-size: 3rem;
        letter-spacing: 2px;
        color: white;
    }

    .header-right {
        display: flex;
        /* justify-content: flex-end; */
        flex-direction: column;
        align-items: end;
    }

    .sello {
        width: 90px;
        object-fit: contain;
    }

    /* Botón hamburguesa */
    .btn-hamburguesa {
        display: none;
        position: absolute;
        left: 15px;
        top: 50%;
        transform: translateY(-50%);
        background: none;
        border: none;
        cursor: pointer;
        width: 30px;
        height: 24px;
        flex-direction: column;
        justify-content: space-between;
        padding: 0;
        z-index: 100;
    }

    .linea {
        display: block;
        width: 100%;
        height: 3px;
        background: white;
        border-radius: 2px;
        transition: all 0.3s;
    }

    .usuario-nombre {
        font-size: 1rem;
    }

    @media (max-width: 412px) {
        .btn-hamburguesa {
            display: flex; /* Visible en móvil */
        }

        .header {
            padding-left: 60px; /* Espacio para el botón hamburguesa absoluto */
            padding-right: 10px;
            gap: 10px;
        }

        .logo {
            width: 70px;
        }

        .header-title {
            font-size: 20px;
        }

        .sello {
            width: 70px;
        }

        .usuario-nombre {
            font-size: 12px;
        }
    }

    @media (min-width: 413px) and (max-width: 639px) {
        .btn-hamburguesa {
            display: flex; /* Visible en móvil */
        }

        .header {
            padding-left: 60px; /* Espacio para el botón hamburguesa absoluto */
            padding-right: 15px;
            gap: 10px;
        }

        .logo {
            width: 70px;
        }

        .header-title {
            font-size: 30px;
        }

        .sello {
            width: 80px;
        }

        .usuario-nombre {
            font-size: 18px;
        }
    }

    @media (min-width: 640px) and (max-width: 768px) {
        .btn-hamburguesa {
            display: flex; /* Visible en móvil */
        }

        .header {
            padding-left: 60px; /* Espacio para el botón hamburguesa absoluto */
            padding-right: 15px;
            gap: 10px;
        }

        .logo {
            width: 90px;
        }

        .header-title {
            font-size: 3rem;
        }

        .sello {
            width: 90px;
        }

        .usuario-nombre {
            font-size: 1rem;
        }
    }

    @media (min-width: 769px) {
        .logo {
            width: 50%;
        }

        .header-title {
            font-size: 3rem;
        }

        .sello {
            width: 90px;
        }

        .usuario-nombre {
            font-size: 1rem;
        }
    }

</style>